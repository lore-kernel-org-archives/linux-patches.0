Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438650;
	b=J0Qg4a2RVK2vK6CF4u9uLYwXfrDaYwm63mmnMsFNOC91tOB6+Z0xQhD0PU8IVsdG5nlE
	 0Ps1l6DYoKzQVQU3jerYG6KVysZIaio1Ga/IATy29pGnggMyCYdCGBzcfCO3AlkmrccGd
	 ncg+EgmYjUA96TrqEhhw5T61uzUtsLEMZBWm+5XGUW1a9/A0UEKPgJlk7L4I0fh9n1hk5
	 vMAMsrpeOQSBJ2DP3fJbW4jYRd9iJ+iME+IereNsQjh4ynfaT1TAjaf0TreCnFcp6t7tH
	 uE1CigttVvoiGa+s5chWz+GZqCIylLArIyvqeDcKquBcPt9d+wpyjcQD+dFi8A5XuZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NptsGOizDMBheH9GUuoZBSJwZwAoZ5yEERVD2VD120w=;
	b=adZkq8ckje0tRp0UcsEwAAZy4RYQvm+3o/Y6KSjYIW7vVKYPzPfwkH9wJiDnIb0FaM4a
	 5XZiSu/NaObY9ldyowb4o47kU5WW0KZZcWvRdkPsF7kJcDMr+9pdL79d4ywvkEGj/Epyq
	 RweR9rN98LyGoWDF+E5eaAqcl5HI325IhX9cOnHvftNTzhT7bUSn3IzxCGbKxEFHUPrlk
	 YRB8RjBayVKWlLmG5rXpY8v0tKQWhnZx3XS7Ja27pW/secWiscBNhe9RjcMJHTzgJOo/E
	 Cs4HiO169f8m3bLlSdtJBhTpkwxo+9vdfhXkMppxzYJIdZOjwtn1E7OK4Rg5ZbbryJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PTbXYH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EC5606A320;
	Wed, 16 Dec 2026 16:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2PTbXYH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C561F00936;
	Wed, 16 Dec 2026 16:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438650;
	bh=NptsGOizDMBheH9GUuoZBSJwZwAoZ5yEERVD2VD120w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2PTbXYH+Qup3o/GSG95elDTfL65msWRTEUOwxpYxScC2dZFL3KVMv0EtCGFQRBCYm
	 XNf+MBeIKTOGbPrKVeaxn1IlyK13ga9CxvOLHVOVTrnWme8lNeGZY7/GgEWiiAqC76
	 r/gz/KkXm+bLVoTCtfHnac+tQ6CA2KoJvwq55C4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.18 418/986] Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
Date: Wed, 16 Dec 2026 15:44:37 +0100
Message-ID: <20261216145339.160737356@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -9155,9 +9155,9 @@ static void add_advertising_complete(str
 static int add_advertising_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
-	struct mgmt_cp_add_advertising *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_advertising(struct sock *sk, struct hci_dev *hdev,
@@ -9241,7 +9241,9 @@ static int add_advertising(struct sock *
 	if (hdev->adv_instance_cnt > prev_instance_cnt)
 		mgmt_advertising_added(sk, hdev, cp->instance);
 
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed then
 		 * cancel the current advertising and schedule the next
 		 * instance. If there is only one instance then the overridden
@@ -9288,7 +9290,7 @@ static int add_advertising(struct sock *
 		goto unlock;
 	}
 
-	cp->instance = schedule_instance;
+	cmd->user_data = UINT_PTR(schedule_instance);
 
 	err = hci_cmd_sync_queue(hdev, add_advertising_sync, cmd,
 				 add_advertising_complete);
@@ -9517,6 +9519,7 @@ static int add_ext_adv_data_sync(struct
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 	int err;
 
 	if (ext_adv_capable(hdev)) {
@@ -9531,7 +9534,7 @@ static int add_ext_adv_data_sync(struct
 		return hci_enable_ext_advertising_sync(hdev, cp->instance);
 	}
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
@@ -9593,7 +9596,9 @@ static int add_ext_adv_data(struct sock
 				  cp->data + cp->adv_data_len);
 
 	/* If using software rotation, determine next instance to use */
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed
 		 * then cancel the current advertising and schedule the
 		 * next instance. If there is only one instance then the
@@ -9635,6 +9640,8 @@ static int add_ext_adv_data(struct sock
 		goto clear_new_instance;
 	}
 
+	cmd->user_data = UINT_PTR(schedule_instance);
+
 	err = hci_cmd_sync_queue(hdev, add_ext_adv_data_sync, cmd,
 				 add_ext_adv_data_complete);
 	if (err < 0) {


