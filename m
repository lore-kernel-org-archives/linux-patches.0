Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443205;
	b=r6Hbqla89jSI1089Ziotl5u2SMfukmGeu5Vx63OZ683ujdP09YGbZRHZb2G7J9OzLkab
	 0AUd+dRox98yr4eefhZuYZ/TsXraeiwNtli62Y95do3T7oPO1/TdTnNkmaSj3OOGXKcvD
	 m1GpbVzPGFf53KNVinJaEWWomuebBEJBnAMjqxdAYgHKzMqZJJRgHeqgiA95DOkaIaucY
	 5kTVO2zcm+jy/4oRz8Jt06CWYxJfyljZXaWe6TM+/cRLlHTF676DIlkAJRqZWC3hR4RMc
	 179+lcXwV/xoTzDTkLglZ6bWU9NCepVehxNQ7du+k25DKtZvBXEYrEaaB3ubGmVgJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TM4L2I3UbcgermfR11o7P8QPWKS2yC7AdBj7A+sS/jg=;
	b=BiX+Ghj81lbkPZL7MrjWslvw/nrN30Del7VYPrIJ98TQhbV9Nsbvn1lupchG0ShqIuPf
	 81CTwfxei0WHrXAGPKDPF3V+X74o6/EdNL379ffUaR+Za6PhJQIxdebjq1uKJu9DUGAIP
	 /KDD7wv8G7zeQZveFUM90q5irbJwoqoHrT38Desw19n9L5v2zGHipSBMrITiAMst6pXtg
	 nEBZjhVa2y6Djy5/I+jHzAyg/hwIAgZcpp7mLGYssUpixo0bM3kmwy/G58PqQ9RrlFJux
	 7RKfBMu3aM+qEHemOi9OMggIvEHpkJTnc1Z7C7ZW2Is5n0BfxAnXkMMrNnw7k7AxYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1v+HF+lW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5596B606A321;
	Wed, 16 Dec 2026 17:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1v+HF+lW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9951F01565;
	Wed, 16 Dec 2026 17:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443205;
	bh=TM4L2I3UbcgermfR11o7P8QPWKS2yC7AdBj7A+sS/jg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1v+HF+lWYxoVX8dThHYbwE3cLBJfrXMzc2gqBV9MRm8S38xnXfJN8j/y4wxKp3Stb
	 x6tP61cZcBNuAv5INsX4U9hCF+vAkrzADlkXndV/fm/7knpTVZuKskljPo9lM5GKcm
	 PZCi/Rbdi5stk9cuzSD30SAsKknaFAYUGnqP3UZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.6 303/631] Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
Date: Wed, 16 Dec 2026 15:47:59 +0100
Message-ID: <20261216145302.110641598@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhao Li <enderaoelyther@gmail.com>

commit 5052141b19fe0ab2863a12a0dcffac9aac6c8006 upstream.

Updating the currently advertised legacy instance can schedule that same
instance again instead of the next selected instance. Add Advertising
stores the selected ID in the original request after mgmt_pending_new() has
copied it, so the queued callback still reads the requested ID. Add
Extended Advertising Data never passes the selected ID to its callback.

Pass the selected ID to both callbacks in the pending command's user
data, and keep the request ID for the replies and completion cleanup.
Extended advertising controllers do not rotate instances in software, so
keep scheduling the requested instance there, as both callbacks do now,
without cancelling the rotation timeout or looking up the next one.

Found by code review.

Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Cc: stable@vger.kernel.org # needs adjustments for <= 6.5
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/bluetooth/mgmt.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9100,9 +9100,9 @@ static void add_advertising_complete(str
 static int add_advertising_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
-	struct mgmt_cp_add_advertising *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_advertising(struct sock *sk, struct hci_dev *hdev,
@@ -9186,7 +9186,9 @@ static int add_advertising(struct sock *
 	if (hdev->adv_instance_cnt > prev_instance_cnt)
 		mgmt_advertising_added(sk, hdev, cp->instance);
 
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed then
 		 * cancel the current advertising and schedule the next
 		 * instance. If there is only one instance then the overridden
@@ -9233,7 +9235,7 @@ static int add_advertising(struct sock *
 		goto unlock;
 	}
 
-	cp->instance = schedule_instance;
+	cmd->user_data = UINT_PTR(schedule_instance);
 
 	err = hci_cmd_sync_queue(hdev, add_advertising_sync, cmd,
 				 add_advertising_complete);
@@ -9460,6 +9462,7 @@ static int add_ext_adv_data_sync(struct
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 	int err;
 
 	if (ext_adv_capable(hdev)) {
@@ -9474,7 +9477,7 @@ static int add_ext_adv_data_sync(struct
 		return hci_enable_ext_advertising_sync(hdev, cp->instance);
 	}
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
@@ -9536,7 +9539,9 @@ static int add_ext_adv_data(struct sock
 				  cp->data + cp->adv_data_len);
 
 	/* If using software rotation, determine next instance to use */
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed
 		 * then cancel the current advertising and schedule the
 		 * next instance. If there is only one instance then the
@@ -9577,6 +9582,8 @@ static int add_ext_adv_data(struct sock
 		goto clear_new_instance;
 	}
 
+	cmd->user_data = UINT_PTR(schedule_instance);
+
 	err = hci_cmd_sync_queue(hdev, add_ext_adv_data_sync, cmd,
 				 add_ext_adv_data_complete);
 	if (err < 0) {


