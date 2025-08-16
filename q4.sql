DELIMITER $$
CREATE PROCEDURE SendWatchTimeReport()
BEGIN

    DECLARE sub_id INT;
    DECLARE done INT DEFAULT FALSE;
    DECLARE report_cursor CURSOR FOR SELECT DISTINCT SubscriberID FROM WatchHistory;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN report_cursor;

    report_loop: LOOP
       
        FETCH report_cursor INTO sub_id;

        IF done THEN
            LEAVE report_loop;
        END IF;

        CALL GetWatchHistoryBySubscriber(sub_id);
    END LOOP;

    CLOSE report_cursor;
END$$
DELIMITER ;