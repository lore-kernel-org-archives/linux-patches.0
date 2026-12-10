Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917853;
	b=onKwqJQ+nqM4LXiNAjMr9kIFLgVYMYABeV/l1Zx5nynQdcbsHkInR/DmM9u2iDBNszSs
	 y9sILUOxRP4lY1v91Kr5/KHkHrWn++CSExhNo80gHon/OK+uu3o4YLJdPSKOv6+8MNITH
	 QSECsrTcZbaRPg8TvweawNCOWXhxDw4lEu1bXr8FcEEYTLw/QHZRaC+Tah1JbqB00Ztta
	 Xzj/JVQBe5XCuHRaaZdRejFG+RrCF+QhDhMEmsBblpGJUrUUoI9NiW6vFCOlD0uEYdOUh
	 K7jYbxjeLkMu2vka14sa+hRy50Ds6V7PkzDvrUHLmDa5Hzj4r+V71az3yvW6kzeKWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gu4Druo03PJ8I6bgjIlYuRTRIUs5pMkj7qL38j+N8gw=;
	b=HYAAKhd+QlPgMcwzygelVQgEVSPDjabLMizWxkLtbMXK1+GSVGvSLKmcxl0eE6sTx2HH
	 7XeNlfuHPuWabIgDVihwCnJSCRUUL5HUW/w6qh7JybavJ9HpJD1MIJZaYWy+n3MVBB3W9
	 yHzV+g3282SnL1nDHAapRS3NfQg7w7+dACSigpZ/r4skvIzZteB/UxcvpyCBUPqIRMCNe
	 0NEcjXp8Jex8rLNWF/wBuIUvhNQ9TKtuXXUKaln7G0Up1peGkeNeb5uO5LOI/DVYWdV7F
	 a4qlNGljlL6wxKZZHp4hnEi8i9Y5FewbTFKOwIPmuZSSJmngbLH8QIK/28r1KilnHjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Leyfw1G0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113CE606A31A;
	Thu, 10 Dec 2026 15:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Leyfw1G0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647701F00936;
	Thu, 10 Dec 2026 15:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917852;
	bh=Gu4Druo03PJ8I6bgjIlYuRTRIUs5pMkj7qL38j+N8gw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Leyfw1G0wOTMpl7ehi8vUwIpzApmKOE0OL0o5ZWsejWUW+md0KxTX2ntpq6JWWybf
	 ONypnzQV3IwfCXj8IzHjHC7Ejhu9oJYm/34Z0cneh1qp2ZjGZPn07vkOCHZlbk0Dpv
	 Bj3MvyHs1Qv1vFPh1PkT/bIA9jiC5GCJgDw6kv5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <andrey.misyrov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 377/443] Input: elan_i2c - release firmware on the too-small error path
Date: Thu, 10 Dec 2026 14:39:40 +0100
Message-ID: <20261210134030.114208007@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrey Misiurov <andrey.misyrov@gmail.com>

The 6.1.y backport of upstream 76b0d0baa9ae, commit 331d49b4e1c9
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.1.y fw is a plain pointer, released only at out_release_fw, so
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

Fixes: 331d49b4e1c9 ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
index 449fd18c83347..f0c0b5d687f8d 100644
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -665,7 +665,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */
-- 
2.53.0



