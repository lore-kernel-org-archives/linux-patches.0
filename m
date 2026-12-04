Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386570;
	b=OHwCD48qrPR4UFyT+v8C5Y+IQezmBh540d/21yZX8xj86Jnj/URv4mIjO4HSlAbi6yEN
	 Pn2X9QnlLOZwzPJbYVdGOFH7GX7ek1YihhMJlMMI3h+TF2XJv0YG+0Rp37cNjlQ73r69g
	 388pee8U/X/G2E36FWkTrSwC6IElwTCbq5lXBgd2a9rGs0ouyUhRKekoa+L3cCYP/NqtE
	 Jt+A0l0v/gGuT4JdmgkOukHU5IkIaElbGffyvnDNdMjMFMvWUmcVslWWcsnGXqNt3KAS1
	 ySLkcVbj+9R0PAxcGZBSTeKA80T8BY8rvEiM16oetH8bmgJ/6+qbkb7HQtu1A2wrYkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=54UlfyDnOmEY/NrOv2a81tPnGnFgeFgYSMYMEuP6EJE=;
	b=NS5itiZVXQid76VL5sx2AnVK612EQQ1GO9lmtyQfXE/qD0bj5iF/yLCwImZ9ymJFGm2B
	 ZUOfpEEkPrEA7dx7K74xLiMj4SYctE7bu4DwruyVd9FaL09LPbF65HsEApDWF1NnOorsg
	 kyd547RpjKWjLfshmwozYFA88MJ+CKOCEyzlP9ax9K4tdijWDMO1pswcvILT0FGMCndGj
	 CYlBDXJrpXcNzFf1N0KIpfcIIoqA4fm7Wlm0Ok1ZgCJituGo68wO/onhx1zxsWJtCwR6B
	 nDFyB6Hsg6CCuSf47DNuhv0sO6wQxZpWoKDtzevxLdVwiURzGqj2cueBxIxrZgmOEVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LATzB3wY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37318606A322;
	Fri,  4 Dec 2026 12:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LATzB3wY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78F201F000C2;
	Fri,  4 Dec 2026 12:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386569;
	bh=54UlfyDnOmEY/NrOv2a81tPnGnFgeFgYSMYMEuP6EJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LATzB3wYkTannIPaegxXEHlXnoHUWrembpxvQ2mAhbwOMA0bUEvZObEI9WKWqfJth
	 97kjk/ANMOoh8bKhUeDeKzFEb9xliLk6Prt+tJ8caO35UuWgUkRdaUmcZATGyoS2va
	 rpphEBPxCHKjAJdzPqJUFvpZODbMOLObAZyHCvY0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.6 1018/1167] Bluetooth: MGMT: Fix runtime config status opcode
Date: Fri,  4 Dec 2026 19:07:25 +0900
Message-ID: <20261204100728.724747622@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Xu Rao <raoxu@uniontech.com>

commit 4728474344793dd67956e03a2cb244b71383ef7c upstream.

The Set Default Runtime Configuration command uses opcode 0x004e,
but set_def_runtime_config() reports its invalid-parameter status with
the Set Default System Configuration opcode, 0x004c.

A management client that matches Command Status events to its pending
request by opcode therefore cannot associate the response with the
request it sent. Runtime configuration parameters are not implemented,
so the command still returns MGMT_STATUS_INVALID_PARAMS.

Use MGMT_OP_SET_DEF_RUNTIME_CONFIG for the status event so the response
identifies the command that was actually handled.

Fixes: aececa645dc7 ("Bluetooth: mgmt: Add commands for runtime configuration")
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Cc: stable@vger.kernel.org
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/bluetooth/mgmt_config.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/bluetooth/mgmt_config.c
+++ b/net/bluetooth/mgmt_config.c
@@ -349,6 +349,6 @@ int set_def_runtime_config(struct sock *
 {
 	bt_dev_dbg(hdev, "sock %p", sk);
 
-	return mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_DEF_SYSTEM_CONFIG,
+	return mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_DEF_RUNTIME_CONFIG,
 			       MGMT_STATUS_INVALID_PARAMS);
 }


