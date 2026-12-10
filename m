Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915074;
	b=nsiV/PLTynykmYEEZEOI8p2APF5m9vUyF17ENenVuKmnrJOHoWPaFLMisJWJMICRw6M2
	 GaRirQ5xY1XUKDzDUv6eEyrwH4T1ccK8FG9Y5ohYGrx1qMgAJOuh9dJn4LGpUgHCLt6Xu
	 5Tl5tcKBBoQNKgsErV/B36ae1TZYiJGsOMeKzOEddzXjWdKJ5292D5XnnFXaqeMNo3gTV
	 Y+3d2h8GY5NVif/6pMSvxoLPCj2UvCE+LOFnpKcADDInhLRsq1v+VL2rrNHG7xr8NGHES
	 9+5aPyc6VqKYvk/pOUkPLo0AWF089dSgxGI6XXyr9r3Qhf/IgJKaQGEs41e9jX/wdrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Wuft7dbkVVWO3JM2YF93lP38QPp8OcViHGS044uleA=;
	b=YP08GfWnCqxIf4fJdLApPHPlrKYM/W2xtdHQsUzKop5K8Idr0VpowgYUv3SUEgYk7NdP
	 YCFi51keTNLTR6nXjA7JCXL9ahe995ufeRuMJSNgSujoheuohAVaQ58249I9AAgcpv+A+
	 50n7Ip2aa0gGEcLEBG2N0KH6YJUhgdBtxW5G0jOZsfhgtsOwzzxpnh3UaLaL71kiaCTrL
	 2a0pgpo0E94w99ZL7jnAeTFaPAVWEM9fjJFHdCrGaIPGlnA7rZny1YkuTtXkAyP3duMrU
	 SDS/pw4K/jR2NMBklvzJwDFAQAHV8W/PvG7BBehzBzmbWq/y4GpCV3EWLeO2TStWemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=roX272JM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833E0606A31A;
	Thu, 10 Dec 2026 15:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=roX272JM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C121F0092B;
	Thu, 10 Dec 2026 15:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915074;
	bh=1Wuft7dbkVVWO3JM2YF93lP38QPp8OcViHGS044uleA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=roX272JMnIpAOLapLeXSfRf+69KohB0phfDiJAyaI5CLWCRcnr8oKdXJhK1PfUY0I
	 QX83ObS7kIoQYyzv8qHbLywnS+jkc1BaYoLHkLmzulo6nGMF3LD0xJ808RpLBoC2+2
	 RddUC8xF4pviJ59HFirfMzB23bcaNSqWpb55JzK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <andrey.misyrov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 494/592] Input: elan_i2c - release firmware on the too-small error path
Date: Thu, 10 Dec 2026 14:39:25 +0100
Message-ID: <20261210134044.780729425@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Andrey Misiurov <andrey.misyrov@gmail.com>

The 6.12.y backport of upstream 76b0d0baa9ae, commit 3b37190ad3de
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.12.y fw is a plain pointer, released only at out_release_fw, so
each write to update_fw with a too-small firmware file leaks the
struct firmware and its data buffer:

  __kmem_cache_alloc_node+0x367/0x5e0
  kmalloc_trace+0x36/0xa0
  _request_firmware+0x2ad/0xa90
  request_firmware+0x41/0x70
  elan_sysfs_update_fw.cold+0x35/0xbf8 [elan_i2c]
  dev_attr_store+0x42/0x90
  sysfs_kf_write+0x114/0x180
  kernfs_fop_write_iter+0x337/0x530
  vfs_write+0x54e/0xbe0
  ksys_write+0x116/0x270
  do_syscall_64+0x88/0x160
  entry_SYSCALL_64_after_hwframe+0x6e/0xd8

Go to out_release_fw, like the other error paths after
request_firmware().

Fixes: 3b37190ad3de ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
index 57132c2e4877e..34693dcb84b58 100644
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -664,7 +664,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */
-- 
2.53.0



