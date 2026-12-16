Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434833;
	b=P12MtVffs2t3pLVLeD6ntkfPTlly+BuECiPQSbXM3GY1ovzVCQADu0xOj02JtzTQlawZ
	 1PEa7cMLYOSU0IhjJ5ugxOI5KkXjaaxmA956NpypVFwmxYr6VWghey9boT47JHsgGa9jQ
	 fo09vBpAbb2AeT4UBLh48o6Gz6+Euus2M+IZiesQYIigfVYNJKhYY4TcaYxC9h2d/MtRU
	 zKTZ/L/BcPJocIjADgg7fFObMic+EhQIoOSmEHHMBUl+P9qdKiEz4+8JvzJMUNK3MvLtl
	 OzHMXGb0d5886PG/6d8lZCMcL73kw6DUsU8MugGClFrXt62o94Euh8BIQRmYA/cGBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wdSu1AMc1mW+Q56+Re/wScbKzeQhDQVxY6m2HCq1a1o=;
	b=q+wNAI24cDT5hcA1/8vqOnZl5Koa/cncnZIBQ/r7BvwMw/YtffPlk8THw5fN+yfvJ240
	 yl/I+Dcm/cplb+OEvmvWh/F26OlXXxcUOgGomV1VvB7ExA8ytxy1xNaGfCsTjU92IZ60b
	 OeUjAK1eEtVzVd4CvUs7O9vhNWNUJrVVjyrttrvmlyUEuFifbYQb2VUMLaZGAkSlBRWrU
	 KFSf3jM5uinQNXBaOkBvoJavKc3rjzKZC6wHfqWsNwDAG1idVjDIqdzjIgp6rwAY9xax+
	 zhUYCfNVSLqWjGMuH6BYqMMJs7JTq32V9ATUpfGDqUnvMZ/wyVLs+jkeWVbp2wB864g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zl0+Hixf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2902606A322;
	Wed, 16 Dec 2026 15:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zl0+Hixf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431B81F00936;
	Wed, 16 Dec 2026 15:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434832;
	bh=wdSu1AMc1mW+Q56+Re/wScbKzeQhDQVxY6m2HCq1a1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zl0+HixfjmkkhCwAvgfTtpYqv1sqt16Qaea8JmQXXSZb4yeixu50iGGwNxQJP8wde
	 QCbDzImT+4+6/ylItTf5K50ywPbjdPSyU+ETz+2vpag1JrahMjMNm/WQQg1VmR7rjw
	 1upbsCIk72+YIRlznAqqLZACwZNNtVmYz/3TDmIQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 7.3 0484/1124] Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
Date: Wed, 16 Dec 2026 15:43:45 +0100
Message-ID: <20261216145354.601796750@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -9278,9 +9278,9 @@ static void add_advertising_complete(str
 static int add_advertising_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
-	struct mgmt_cp_add_advertising *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_advertising(struct sock *sk, struct hci_dev *hdev,
@@ -9364,7 +9364,9 @@ static int add_advertising(struct sock *
 	if (hdev->adv_instance_cnt > prev_instance_cnt)
 		mgmt_advertising_added(sk, hdev, cp->instance);
 
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed then
 		 * cancel the current advertising and schedule the next
 		 * instance. If there is only one instance then the overridden
@@ -9411,7 +9413,7 @@ static int add_advertising(struct sock *
 		goto unlock;
 	}
 
-	cp->instance = schedule_instance;
+	cmd->user_data = UINT_PTR(schedule_instance);
 
 	err = hci_cmd_sync_queue(hdev, add_advertising_sync, cmd,
 				 add_advertising_complete);
@@ -9640,6 +9642,7 @@ static int add_ext_adv_data_sync(struct
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 	int err;
 
 	if (ext_adv_capable(hdev)) {
@@ -9654,7 +9657,7 @@ static int add_ext_adv_data_sync(struct
 		return hci_enable_ext_advertising_sync(hdev, cp->instance);
 	}
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
@@ -9716,7 +9719,9 @@ static int add_ext_adv_data(struct sock
 				  cp->data + cp->adv_data_len);
 
 	/* If using software rotation, determine next instance to use */
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed
 		 * then cancel the current advertising and schedule the
 		 * next instance. If there is only one instance then the
@@ -9758,6 +9763,8 @@ static int add_ext_adv_data(struct sock
 		goto clear_new_instance;
 	}
 
+	cmd->user_data = UINT_PTR(schedule_instance);
+
 	err = hci_cmd_sync_queue(hdev, add_ext_adv_data_sync, cmd,
 				 add_ext_adv_data_complete);
 	if (err < 0) {


