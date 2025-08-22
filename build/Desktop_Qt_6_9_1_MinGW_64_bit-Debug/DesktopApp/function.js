function getMessage() {
    const messages = [
        "Keep pushing forward!",
        "You can achieve anything you set your mind to.",
        "Every day is a new opportunity.",
        "Believe in yourself.",
        "Success is a journey, not a destination.",
        "Stay positive and work hard.",
        "Great things take time.",
        "Never stop learning.",
        "Your potential is limitless.",
        "Dream big and dare to fail."
    ];
    const randomIndex = Math.floor(Math.random() * messages.length);
    return messages[randomIndex];
}
