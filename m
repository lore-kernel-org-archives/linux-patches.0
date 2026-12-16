Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435468;
	b=IG41+X+roJVSsoSSN9G2WFeB9uN+5okrqjPzS8fleX3gCo3QubftG5hGS65hmiah+7gG
	 CQz86EDJQhuPTtU3vIk0BeBfXRpkDsOESo2+/ZeLKiXM1krz1RC6kGiqE0pM+pZKvIn+W
	 iqMYqZoMt4crDYV37r0/4xPqp/4wfQkZgUU26NjMsj6QA2IEU6NGgBSibMsiVmD7l59Ok
	 6eRhrnvbjjIuZ7QQ3N6DeAxKSG9K0QcOIVyb5mFbG3gMtIn33Rsa9iqVG5nMnKoQt5XMS
	 8Z4amEu8WM3uzaQz7svocO1vrQp47Gh7FvdRvt9hQvKPmUnH/DuSg5Hqy8pPayJTkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=muT73+/248FWERSG5V6Px/9s+UIJ9qDneTAUUw3uKhA=;
	b=yPpzf2396/LGY+qs8mLamZsugzuMEKU8HBI23XLwqVggCV25dTq8P6DUVc6OFJ/nO+sv
	 Zjp0q6HHHNnsme77ETNNIpEutxC4MuSQbcIlZuDftt119/3UdXpPPffhQwBWsTiZwub1+
	 wlQ/JtOHxUSQVYveGJ8iTfL2SOkknNjci+XXrB/kCOCjXfK8EHyMPpvDwCeuz2HHjtb2F
	 5lFSjkBpraAjZrUlEywMlqcd4cbBq0uwEwGcsath5NPNvPIhtBTheK1faS6J6r8V/IWNB
	 WZvRyYBqO68eEX35AgBoFjqfAjQ843RU+vIHVeouv9EVFY/5eP1/ibGcUsDcaoiMOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iqtFmOed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CAF606A320;
	Wed, 16 Dec 2026 15:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iqtFmOed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B121F01562;
	Wed, 16 Dec 2026 15:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435468;
	bh=muT73+/248FWERSG5V6Px/9s+UIJ9qDneTAUUw3uKhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iqtFmOedhmQqHxToF6eLtPyYMlVXlWi+hHG9CWA/W7qePGkA4aD+p605ZYU+rhp9Y
	 MkoxDTZu7u3vPm9LXM0AiYquGostU7ke4La9aYYtrmSwqlyGXg+fuHMOx9RkbG4fqL
	 XsRyqtzx/FVNLqnXO8NFJ9rKhImBuyQmaZumhr/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@kernel.org
Subject: [PATCH 7.3 0712/1124] usb: mtu3: Prevent dr_work rearm during teardown
Date: Wed, 16 Dec 2026 15:47:33 +0100
Message-ID: <20261216145400.609059357@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 814360eb865c185bc01fe1ce7df7c8c7d5bb7375 upstream.

ssusb_otg_switch_exit() drains otg_sx->dr_work with
cancel_work_sync().  A later queue_work() from ssusb_set_mode()
arms it again.  Callers that outlive the cancel are the role-switch
store, ssusb_id_notifier(), and the manual-DRD debugfs mode file.
The role switch is unregistered on the next line.  The extcon
notifier is devm-managed, and extcon_sync() invokes it after
dropping edev->lock, so unregister is not a barrier.  The mode file
is removed only after ssusb_gadget_exit(), ssusb_host_exit() and
ssusb_rscs_exit().

The late work calls mtu3_stop() or mtu3_start(), writes IPPC
registers and calls pm_runtime_get_sync().  dr_work is embedded in
the devm_kzalloc()ed struct ssusb_mtk.

disable_work_sync() rejects a later queue_work() and drains an item
already pending or running.  Exit does not enable the work again.

This issue was identified during our ongoing static-analysis research
while reviewing kernel code.

Fixes: 18cfd7b85ced ("usb: mtu3: rebuild role switch flow of extcon")
Cc: stable@kernel.org # 6.10+
Assisted-by: LLM
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Link: https://patch.msgid.link/20260922032359.687286-1-mhun512@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/mtu3/mtu3_dr.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/mtu3/mtu3_dr.c
+++ b/drivers/usb/mtu3/mtu3_dr.c
@@ -326,6 +326,6 @@ void ssusb_otg_switch_exit(struct ssusb_
 {
 	struct otg_switch_mtk *otg_sx = &ssusb->otg_switch;
 
-	cancel_work_sync(&otg_sx->dr_work);
+	disable_work_sync(&otg_sx->dr_work);
 	usb_role_switch_unregister(otg_sx->role_sw);
 }


