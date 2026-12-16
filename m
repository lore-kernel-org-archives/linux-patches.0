Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438658;
	b=jE9a6ymLMOoFGVQivVPVkzVqniAKiLu5kc4LP1N8qppvv99pWDq9dMyz7f7I/GVWEUB7
	 Chu4X9YINU7mjNgrnwjajbvI2uqrTvnh2WMox/R33JNDnHuA/mLStB70lo3zrzBfB9Ez5
	 q/BqskyYLf2hcA0pgJcTzlmj9l017wSXMlNVS0w6ZnrW6TDHH2RXvE2GK8OMNtrkCXFRC
	 XlYnpw/lskbuX6Ie8qcCR7w1G6ML2zuSRUvLAijQr9Um2i4s1sZoNe3uGtD64AjcRPBve
	 aC9yHBTcwd6Zc/09d/cy67PJw5z8EKzCrv+Y11Zo1gXbIBI4nhrBPek+QWAosp7ws0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vGPzmbQ7UKf3yuWgEu1gCP0rQ8wHqdsFHfE2PfUPs4Q=;
	b=GvpiPkjGypf/unGezaCfGHq1sRhu0i/vsBcQrxn+JSplFtG6K6aF03L3Awr42VR8ADwC
	 WkXaQ1RWcfUox3SHcvv0HESrvAZ5zyVhSfJGDipS8gLT08obUHr3hom4P7op8hLIOPUwS
	 d33BFCflbDBMdXdb7HTUV4RCARB1pm6SsVr44aa/3QAnMiVMLR69fN3UeqVEvnWI6iWjU
	 Nw1pg5LZDMVOfv6Sp9nZBwIG7+Q/1yyZ0J/L3ldnPfh51kFxBXK8qnTOTg8u5odvcobQo
	 QWPBHravSbJLjfj9MRh9ug2pcHIilu6QMN/BeOhcz60rP6ubGVMzBEbwwtjzHsPpl/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i0hHLwXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA8B606A31D;
	Wed, 16 Dec 2026 16:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i0hHLwXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160421F00936;
	Wed, 16 Dec 2026 16:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438658;
	bh=vGPzmbQ7UKf3yuWgEu1gCP0rQ8wHqdsFHfE2PfUPs4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i0hHLwXWTGu37WD4CmtttcGuFO2My2Q52tNsmVSIp7dcfSPf4NABPIzBXMVED3yad
	 KZEp2GZTqUJUlVyxi+jL3czKvX0dR7ihgfAEwXsgNd0Gp/+S3DSQQdMQp3P4E6d3mI
	 xlL3P2UO8yuNfATA1waDdar/aSJPDOh5KpZuJY80=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.18 420/986] Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails
Date: Wed, 16 Dec 2026 15:44:39 +0100
Message-ID: <20261216145339.203283642@linuxfoundation.org>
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


