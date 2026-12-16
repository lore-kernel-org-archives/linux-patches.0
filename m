Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441313;
	b=IAJmXRY7TE3C5mSTiOwiTFa22SGU12UFmKTuk0nnswwHvSkC033UkPza+/v3u1UAEJiz
	 HnTGqllH0Ec0W8Yov+YV0bHCIOERIsFps0nIEgdvmGQAWqCA8uFp3XNecH71nVbhI1TmP
	 9N0Gm4591NXGnrMqhqsoL8oxusxeFX0ltfbvdm5erAyH0VWSK+9tbfZW+z9V0P9A9eZWV
	 Ucqi2IX2u038UPxD5DcTIHEYwBpPlI9votHIBBQuzencj4+fFYB15b7+I0jCsIveOPn+S
	 OFdN44DZkA2YzcQ8ls3eyoCoFNoP5feOHb8gffY+5q26lAXx5vxGFGf0VvGT17EMuDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Op6ArKaYL1qBeaBt2dZHj/QEnIKz4BfTVxcjCK/EnmA=;
	b=dHXEn1Ad/1hSsRfZDYikpwL17MMZmR6UO44Ih74Vhqv/T0ljAQy330hZXbSwFPJsMefQ
	 yg7leveOmROoNPGtAcx+ENqK/yBnKOES5f06AuwyitdHZDHHOQ9D//njoBuslotwfAyqN
	 KlVFKTDG7SS1ZN+SjQcTT64DD0CG9+Lmf7ZuRaDltzV2rKQ6ZDzxUo/pEaEYcnuX/hvO2
	 IziI4ju+LxFNZi+/4QIGWSBhbQwxvmSqFBFV2J16O0WgcYoGGXc+RiW0up2z4JhK9iD9y
	 KcCHpUAOzL5MIBl0JyYqojr95t2AMqqd50RXRaLb4BeFoJYD2DOrv/y+iC5IezEXJhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FnqnuatD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E531C606A322;
	Wed, 16 Dec 2026 17:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FnqnuatD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446E41F01562;
	Wed, 16 Dec 2026 17:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441312;
	bh=Op6ArKaYL1qBeaBt2dZHj/QEnIKz4BfTVxcjCK/EnmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FnqnuatDv64mcfkd7Nbj4yFTzwcZY2bUetQp5hz7Xttfgma93/42bYnHlqFu/YkVy
	 2MPSs1b5qFwT6oXjIjwhTAZC2WNDnXnQY0wGFdDrtTRjoFi4XPa2gIcrkVhoyc85CR
	 YY/jeiKezM7miNe/zl9PJ3nvsd+Dx0OQS4oYin/c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.12 378/747] Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
Date: Wed, 16 Dec 2026 15:47:28 +0100
Message-ID: <20261216145316.211066391@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -9233,9 +9233,9 @@ static void add_advertising_complete(str
 static int add_advertising_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
-	struct mgmt_cp_add_advertising *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_advertising(struct sock *sk, struct hci_dev *hdev,
@@ -9319,7 +9319,9 @@ static int add_advertising(struct sock *
 	if (hdev->adv_instance_cnt > prev_instance_cnt)
 		mgmt_advertising_added(sk, hdev, cp->instance);
 
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed then
 		 * cancel the current advertising and schedule the next
 		 * instance. If there is only one instance then the overridden
@@ -9366,7 +9368,7 @@ static int add_advertising(struct sock *
 		goto unlock;
 	}
 
-	cp->instance = schedule_instance;
+	cmd->user_data = UINT_PTR(schedule_instance);
 
 	err = hci_cmd_sync_queue(hdev, add_advertising_sync, cmd,
 				 add_advertising_complete);
@@ -9595,6 +9597,7 @@ static int add_ext_adv_data_sync(struct
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 	int err;
 
 	if (ext_adv_capable(hdev)) {
@@ -9609,7 +9612,7 @@ static int add_ext_adv_data_sync(struct
 		return hci_enable_ext_advertising_sync(hdev, cp->instance);
 	}
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
@@ -9671,7 +9674,9 @@ static int add_ext_adv_data(struct sock
 				  cp->data + cp->adv_data_len);
 
 	/* If using software rotation, determine next instance to use */
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed
 		 * then cancel the current advertising and schedule the
 		 * next instance. If there is only one instance then the
@@ -9713,6 +9718,8 @@ static int add_ext_adv_data(struct sock
 		goto clear_new_instance;
 	}
 
+	cmd->user_data = UINT_PTR(schedule_instance);
+
 	err = hci_cmd_sync_queue(hdev, add_ext_adv_data_sync, cmd,
 				 add_ext_adv_data_complete);
 	if (err < 0) {


