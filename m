Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442163;
	b=dctg5j14P+SmPC0fSs0mzhAhWDMJ2amGSHzMHKs8BC+EtMDT17yLITkYhvNwgKathUX7
	 WBCKSnc8Er1IcSyvRFuU/8ff4PF3pdWMWXX++NcLGZcdoLFkewIO7sA76cLtGPTaBDd9X
	 EH00x1772vggc3xxBQy8luChpym0NWyc/JjQ6C5lmJgWCC5il8J9CaRdkoxJLoNOi1Ho2
	 BbE3aJ69bAoCiQcSbaKI4O1aLKJ9YUsBIjRaMHMf120uOcSzeXFXUagzPeYV38cytd94u
	 T6iJCAgTfklqMHHto2rM2emT7B1n4bzCl2hrw59AoFuzmKkonjkLhDWDw5j0Bp/kzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+BZ2mmIjH/lO0F02hrW7igSmuCTNw5jY5ofrSdJFHw=;
	b=ADjxAgBu8YWaW0nuoOAQkdc95kk1GNioDxBUIGzihJg+SpRW8BbpyikAMBykVMOVhcLr
	 THVcLyx9gSt5Cu5f+L4wInV6zbdM4cj5RzEXLp/5AkY0NfM9610eGpveiT7huvAt9xP7M
	 HK9Wa+ZA9swqpwYg4XZAHtaKcq8RyB9LCR/RGd69inXVQ2+Hjw2WdTjtF2o4zbhLusDdZ
	 xyPjuwx7DAkzQAhVLcpc8gCpaQ1Q5uFOVegtXaZJHfh7o8EuY8XaiU/dlBMl7+GLPwX1v
	 D49/7WSsR40ujxapfBd4sqA4Nmlim2L/M7ac67K1hdr/Rxg4vftrhMXOoAvZmYHYD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=df0Z7u4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B8C606A31D;
	Wed, 16 Dec 2026 17:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=df0Z7u4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B2C1F00936;
	Wed, 16 Dec 2026 17:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442163;
	bh=v+BZ2mmIjH/lO0F02hrW7igSmuCTNw5jY5ofrSdJFHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=df0Z7u4CBZuyRFsYxbwTAwvU28L58idf7bGJpHGz6i2U8RQa+LCdFGhZ5MxxO18/s
	 wCtzMGYb1yE8Iz4/5POeG3v6qNtarpdNn8YJG2xfgfdICX87PgBuguUfyafUJSJt7z
	 uSQ4xi8hf0HRJK2J9zseliSUsg4bgKa2xViUDdMg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 684/747] nvme: guard nvme_strlen() against all-space strings
Date: Wed, 16 Dec 2026 15:52:34 +0100
Message-ID: <20261216145323.776368547@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 5819086dff9a5662425f45997fc95ca0e62379be upstream.

nvme_strlen() strips the space padding from Identify Controller string
fields without checking the remaining length. A device returning an
all-space Model Number or Firmware Revision, which the NVMe spec's
space padding rules allow, drives the index below zero and reads memory
before the start of the buffer; with an all-space serial number in
front of the model the walk keeps going into the preceding fields. The
negative length then reaches dev_err() as a %.*s precision, which the
kernel clamps to zero, so the field also prints empty.

Stop the loop at the start of the string, like wwid_show() already
does.

Fixes: 2f0dad1719cbb ("nvme: add bug report info for global duplicate id")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/nvme.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -630,7 +630,7 @@ static inline struct request *nvme_cid_t
  */
 static inline int nvme_strlen(char *s, int len)
 {
-	while (s[len - 1] == ' ')
+	while (len > 0 && s[len - 1] == ' ')
 		len--;
 	return len;
 }


