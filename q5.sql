DELIMITER $$
CREATE PROCEDURE GetAllSubscribersWatchHistory()
BEGIN
    DECLARE sub_id INT;
    DECLARE done INT DEFAULT FALSE;
    DECLARE all_subs_cursor CURSOR FOR SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN all_subs_cursor;

    history_loop: LOOP
    
        FETCH all_subs_cursor INTO sub_id;

        IF done THEN
            LEAVE history_loop;
        END IF;

        CALL GetWatchHistoryBySubscriber(sub_id);
    END LOOP;

    CLOSE all_subs_cursor;
END$$
DELIMITER ;