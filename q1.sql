drop procedure if exists ListAllSubscribers;

DELIMITER ##

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE subscriber_name VARCHAR(40);
    DECLARE done INT DEFAULT FALSE;
    
    
    DECLARE c CURSOR FOR 
		SELECT SubscriberName FROM Subscribers;
    
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    

    OPEN c;

    s_loop: LOOP
        FETCH c INTO subscriber_name;
        IF done THEN
            LEAVE s_loop;
        END IF;
        SELECT CONCAT('Subscriber: ', subscriber_name);
    END LOOP;

    CLOSE c;
END ##

DELIMITER ;