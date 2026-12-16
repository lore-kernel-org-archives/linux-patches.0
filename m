Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441318;
	b=d/BNlRkraWlxRzFlUnTRAftgzVMO84Bm6t6O67KSef6xfiqxeYIDJPC7O5ZB7X7GEkCJ
	 OIr4EzElLDTfblUEzPD1IET/2ErR2x1EgqLnVphkpE97/n4aV9/H6u2uZ1VzMFrMKa/VM
	 YF3hkhYi7VeNRMmVyvc9vgTO+DDFHOvb2CN2BVl3vcO6ZcIKq+7Y2PsMdwxYsiJ+w2fI0
	 9i5SIQbjxuzPoYF1T1/KN38jOWvH7Vm62BrA87kWHizBP75H+RT/AIhYd83WTnbzk+Uej
	 VXIMUjnKkfpqTASFbq+HD7OaC4pSmjWSc23waXGpYKvdvkOrfi03wUk75DIfC4NS1NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QWpHcQXG4GwKmpo0/QYOV2nwyBiuUb4jnYPJAuaHs8E=;
	b=oNt0p2L5v/E/5AToENRsd8uSr2SbO51Zf8pafEo9hHtYu94+ONGfIWmALockajW4OseJ
	 X86c/0nYKAhTd65ckOcO3bEAFJZMlSNLvNDk364u7DCEL0SRsGQIbP8C4VVUlk0+rI6+W
	 uwdh+XjNM+a0hYXATpLe25WsAYvm49n3cPllioq3CwfSsmE5iKGdUAAOsipmHEJ0S+sUJ
	 z8BK/CB+W4oCtlODNvj/0PU/BIFQ3vRrM2KrT0D6OQnWlOOHSXporUpYfmuzy7GCtOFaS
	 t8TkCMoEnBveySUXyV/xK58Zt4k9AArm3mbh6nqUyOaQunxuHZxybrN1oRJGwBAHmBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ORoXoFjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAF2606A31D;
	Wed, 16 Dec 2026 17:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ORoXoFjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07741F01567;
	Wed, 16 Dec 2026 17:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441318;
	bh=QWpHcQXG4GwKmpo0/QYOV2nwyBiuUb4jnYPJAuaHs8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ORoXoFjPXKh0xVJqp+3jyZLGgp030BnHvloC1P5UmQQaFjAQLdN9uWzCxxKcHJeuO
	 ZmMetZu3m1a/Igz9bCYGvawgbdaB7GSZrVfNb/8cDXBRVvwqok0huh+F/B4sPeSwoT
	 MOPtlhWmLag6O0sKmSc7jRxl06CBQqYJyIRJRp4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.12 380/747] Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails
Date: Wed, 16 Dec 2026 15:47:30 +0100
Message-ID: <20261216145316.264138689@linuxfoundation.org>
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
@@ -1073,7 +1073,6 @@ struct btrtl_device_info *btrtl_initiali
 	u16 hci_rev, lmp_subver;
 	u8 hci_ver, lmp_ver, chip_type = 0;
 	int ret;
-	int rc;
 	u8 key_id;
 	u8 reg_val[2];
 
@@ -1187,8 +1186,8 @@ next:
 		goto err_free;
 	}
 
-	rc = btrtl_vendor_read_reg16(hdev, RTL_SEC_PROJ, reg_val);
-	if (rc < 0)
+	ret = btrtl_vendor_read_reg16(hdev, RTL_SEC_PROJ, reg_val);
+	if (ret < 0)
 		goto err_free;
 
 	key_id = reg_val[0];


