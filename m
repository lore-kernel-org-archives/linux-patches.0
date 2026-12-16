Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443211;
	b=ifM8cLB23MU5lpkHpbqgG8MaNu3SgTNW5xwOs9D6elaL8kCwq+amK0xwlw6FudBIpu0y
	 hPUeM3npx+bof8F74bDpw/e8Oo06MHNBEKZ5PoGdpsi/kdkX7pV8YXOBfcll5ADzchUHt
	 GvdDry5EtBNfEIUpywJbUjxb1mdYM/up1XXP9rmaaw2q4jEh0Hk5Bdp8uqiJdFowgxm49
	 JTCwxON0wdyMwZnC0Cxsji0DhUEz3IY6QNfiPQuhlahiCpMjljMSdWVUJrDocAx3FAvEM
	 2k7/46mYhl5T+zimPMKB6aqdKnjUt14W5e3K84Dw4CY1WM+E2eZf0jvyQ4M3w0jY7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BznP35I0p15xBy3s+ayYcXU6hips7ZDQHKdalZTFnmc=;
	b=x4hV+sjDvNeBVKpMEmsfCLgjcWP4k85AiXcxz+bfdxNoYXzo01QKaV2KgrJzO3NRXJw2
	 CuTMoozj08/uMQPRtq3ALVMwnwLn5Xs+GhAOti6+wxbnUXTv2AqdpKtLrNRLXQeBttx3p
	 91CexXu9++47I5ZiV0gTlvkHaEfvtOjF5U2b0GCsjKVOpaYsmViIqpjkPc+WqeL9Gw+MR
	 BFcjCf3Y4xnOac7pPRRzMdLxMnH0XkgZITmzDRSXLACb5vm5UuEk33D273RaU1VBnTq27
	 HfQHPFC0ajoNprThyP7N1TlhvsaMrKslQNJDXkvWziU7meXpK1btDRtrZIB9Waw3zug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x31ig9lM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176D3606A31D;
	Wed, 16 Dec 2026 17:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x31ig9lM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645AA1F00936;
	Wed, 16 Dec 2026 17:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443210;
	bh=BznP35I0p15xBy3s+ayYcXU6hips7ZDQHKdalZTFnmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x31ig9lMekEWyly+9Mmnm03g4NFeMA+379coI2cUCop3UAym5JmjJIbOPjEyu3Ala
	 QUKlAHu7ByR5zaZOjMFVCGIDnqeIt4ZeGFerU0sySR5vXlTe5rrbCi0cJm0y6Wqb4s
	 pt6bmDoFY5w4L4Jokj9pfxnzh4xShPZjR2ge8pcE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.6 305/631] Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails
Date: Wed, 16 Dec 2026 15:48:01 +0100
Message-ID: <20261216145302.159649446@linuxfoundation.org>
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

From: Tzung-Bi Shih <tzungbi@kernel.org>

commit c3cdaaa5cb5bd4c256fd0944a5df938529eb8dce upstream.

A NULL pointer dereference is observed in btrtl_download_firmware():

  [ 2592.730992] Bluetooth: btrtl_vendor_read_reg16() hci0: RTL: RTL: Read reg16 failed (-110)
  [ 2592.731005] Bluetooth: btusb_rtl_alloc_devcoredump() hci0: RTL: Failed to generate devcoredump
  [ 2592.731060] BUG: kernel NULL pointer dereference, address: 0000000000000000
  ...
  [ 2592.731906] RIP: 0010:btrtl_download_firmware+0x19/0xb10 [btrtl]
  ...
  [ 2592.732791] Call Trace:
  [ 2592.732883]  <TASK>
  [ 2592.732935]  btrtl_setup_realtek+0x30/0x60 [btrtl]

When btrtl_vendor_read_reg16() for RTL_SEC_PROJ fails in
btrtl_initialize(), the error code is stored in `rc` instead of `ret`,
causing the err_free path to return ERR_PTR(0) (NULL).  As a result,
IS_ERR(btrtl_dev) in btrtl_setup_realtek() evaluates to false and NULL
is passed to btrtl_download_firmware(), leading to a NULL pointer
dereference.

Store the return value in `ret` so the error is properly propagated to
the caller.

Fixes: cd8dbd9ef600 ("Bluetooth: btrtl: Avoid loading the config file on security chips")
Cc: stable@vger.kernel.org
Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/bluetooth/btrtl.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/bluetooth/btrtl.c
+++ b/drivers/bluetooth/btrtl.c
@@ -1041,7 +1041,6 @@ struct btrtl_device_info *btrtl_initiali
 	u16 hci_rev, lmp_subver;
 	u8 hci_ver, lmp_ver, chip_type = 0;
 	int ret;
-	int rc;
 	u8 key_id;
 	u8 reg_val[2];
 
@@ -1155,8 +1154,8 @@ next:
 		goto err_free;
 	}
 
-	rc = btrtl_vendor_read_reg16(hdev, RTL_SEC_PROJ, reg_val);
-	if (rc < 0)
+	ret = btrtl_vendor_read_reg16(hdev, RTL_SEC_PROJ, reg_val);
+	if (ret < 0)
 		goto err_free;
 
 	key_id = reg_val[0];


