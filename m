Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916552;
	b=ZWtXWsLYhn1k5nt2emYugBDIUrnag3mi9pMp/oQzADg0X1qi5jr+rfEmCiTwpA+OKUAE
	 kf4luPUjw1lYS2fyjbXbCAnDAFVMRliDjh8aNS7vdY/rLbeA5+RsPwyn2dqwjVl34/tUz
	 z5h5qGOLKaZQhZSsPTeF47X7tnbq+xnTNJOBiVeiCF+nb3ma9ig4V7WORCNSTPmoDKazy
	 6c1sLRxMtCZLWl0FIiSpz6IDP6fr7r1NRb5fqBGZfWqFMiRMn02rYxTytL9pe72grQq89
	 3xq9bpTofhRzBilryCZsI6Z8iRaGSGmJEcAV7La7WzvV/a0tWYLiB506mvi3slYy1mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mEqkxej/AigAbrdsSd4KSVfaCZhzYiUYFzqHHf6xcLM=;
	b=OaKoPGDcWMdJDDlMulL4laidhxry/CUNe/nO8ICsdzPKa6eVb0ch5MuFeEd+dHhROzkj
	 u+nfZNMJi2wnV6HiW42lQkLacPqu8lxm7ZMaj7rAtzsFzjtR0LxhCSwDTGklRtmaV3BMJ
	 53hOVZmsOjoUXzuCfEmtr32mIG70ukZHew64SZ8YjZJF321E+DrzA+nnpDi6bCkBTlStf
	 OFPbhxNW8uYuwAflqS/pmDQWeyZdVCU5x1p1KgVTS0w/iJQyoGbbn8otvYLasspPirJ17
	 b/9SrsMHn7y0Ad2Dp10PqPRE+i4PI3sgW/ReiGmUq4eA/I08HItOS2xesavZ44tsmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="E/9pxfU9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D66E606A327;
	Thu, 10 Dec 2026 15:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E/9pxfU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB481F00A04;
	Thu, 10 Dec 2026 15:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916552;
	bh=mEqkxej/AigAbrdsSd4KSVfaCZhzYiUYFzqHHf6xcLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E/9pxfU9EaIAzp7G5UtRtuM57d7iYs7IAb1GYFqGJMQF5mB72pIuFJeFgxLsfP1xf
	 ieT82iGVqtd2IMpq2+RbI5DLXfZ0IwlVIWpGE2/lABVHNMT7RRrSEJZ4XJ09g15ndv
	 x4/VHcU9wF0s0uE8RvJBbFfaePFKiwaRNpSCT/vA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <andrey.misyrov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 416/502] Input: elan_i2c - release firmware on the too-small error path
Date: Thu, 10 Dec 2026 14:39:24 +0100
Message-ID: <20261210134034.210063272@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Andrey Misiurov <andrey.misyrov@gmail.com>

The 6.6.y backport of upstream 76b0d0baa9ae, commit 48b0aa9c08a3
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.6.y fw is a plain pointer, released only at out_release_fw, so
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

Fixes: 48b0aa9c08a3 ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
index fd0dfa9f0d891..e0c223070d8fd 100644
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



