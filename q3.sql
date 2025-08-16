DELIMITER //

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE subscriberCount INT;
    DECLARE new_subscriber_id INT;

    SELECT COALESCE(COUNT(*), 0) INTO subscriberCount
    FROM Subscribers
    WHERE SubscriberName = subName;

    IF subscriberCount = 0 THEN

        SELECT COALESCE(MAX(SubscriberID), 0) + 1 INTO new_subscriber_id
        FROM Subscribers;

        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (new_subscriber_id, subName, CURDATE());
        
        SELECT CONCAT('Subscriber ', subName, ' added successfully with ID ', new_subscriber_id, '.') AS Message;
    ELSE
        SELECT CONCAT('Subscriber ', subName, ' already exists. No action taken.') AS Message;
    END IF;
END //

DELIMITER ;
