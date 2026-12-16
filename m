Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439273;
	b=IRuyEILMwdQAGXzs+aa19mP+C873NzhW6HsxfyYSKgBttnCzH0qQ03zCxuHzDZZlOa1D
	 l5jxm5aULfpZDSnB9zDBThnjsAa+KSxnHuklVSeHaxB8fKp9Jz8pUtTsLvKkzT26Wk1Ou
	 feXDeG/yXSlYibyAWoN/16Tu1kX/7ZeF/ZofS8hJBuUVs4vK4w5qhdDIso8eszq3hh7oh
	 fcTHUk40Q65hb1JMca4AVW3ljmt0nUrn0c8I3bTjMUhwQO2GIeZgKCqJVLkvifxbUVYYA
	 DJ3Np9mppWZMjEm/6zyGx7olrYI8MMy8QlxGnfkKVWhdo2y+V7u1YmJ28d3kQQTfJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMiH9gzyTPp4COq0NYhJBnkXaZE+IO7lV8j1U9ciNcg=;
	b=kN3M/MEOdc8fPEh6WzrE5qApImgil54SEt7pVWYZhLf3DN8iz5IPabjduOXArURxVIf4
	 +h0CGgHLla2Fgdvg4uZvtyAstiqBXl0qiFtI8hVsqiMblhTtqY5kZSF7Brurv44LqieTP
	 izejal1nSFWdoGJFiE+KKeQC8Z9QPDyv2o0QO+XBb3xfJ/c0XHCGqZapVTx4e8Q75ncuK
	 yXfXdMerXV1i51HtOOi3bg3DV47fRp7Lw6ROP2LmohdnY4m06C0EPK2Jt61carp9dL/xw
	 2aARgK9iP8tgW9dvb103HikUYW7wFqlHIuhm8b0kE6frwv1LjduIx5UvFUPVaMNa7aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DT6Xl1FW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0AC606A31D;
	Wed, 16 Dec 2026 16:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DT6Xl1FW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5901F00936;
	Wed, 16 Dec 2026 16:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439272;
	bh=CMiH9gzyTPp4COq0NYhJBnkXaZE+IO7lV8j1U9ciNcg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DT6Xl1FWmj9VUwcgccxlf0A899zpUZiW487UnmHOQ7AUVfW4x7budUMcAi8Zfiz9G
	 PreDRiFuL+AJ2OI7ydrfDUafFQagNFGbSqLXccfVGcsZ26MjBRItC9fp1DzQWpnLyr
	 BwEu5sXHgr7upnm4Ta6HNp5Jan67kbrMlu3q8mr8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@kernel.org
Subject: [PATCH 6.18 599/986] usb: mtu3: Prevent dr_work rearm during teardown
Date: Wed, 16 Dec 2026 15:47:38 +0100
Message-ID: <20261216145343.261125465@linuxfoundation.org>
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


