Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386794;
	b=ZWjqZbIRQww+mWc4xpEM9YWDy5k9glyPyTiFG4kw0bq8eyHUDvnJfTOPbrxok/zQ9MOI
	 AjrZKZQb860J4dX+L95IoLTpR+XAojEY+QesgIOqopKfEmc99SNpwGHWlXk5+S6MlwLxt
	 HMiifF4VI+oH3MF74Cmc1rEk2T9qJ/rIquGr1BHahRNIYwz2xvLdrXi6+HOVPYzku/+Wh
	 +u2rAED/gfO6oGttTGzy0v3uaWRcLq5bAbjNhmiPuJCyRo5DWAFV3u4jvoOy86fzSGhpt
	 uaV+EBjHwRbfgue32TJWbJ6O+qhWhQEy2LPL0uxzx9zBLiUbRsMl/C7BbRa3qu/BE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qwebRnjQ3ivRALBwp40ytfVo3DJQrdIGXIpCxDTCG5M=;
	b=K1IettLEKZBFXnqdjlZTUeaZqySXO5t+jmWgn8eAEpA66ugJcFTbJRpfZGUMVGxg3qe0
	 gzpcuKLMmHJ3a/M/ZtSPIkQBhsJeUGFbayQ4KHtoqWfLZbSsViSIq4l6OjxGiBGRuQVh6
	 hkcZNPsrb3uaumG6txZJrTSpzT3VLYxsODQsuZ42ctxpuBaNh5RQNvfzLFdAKtdWrGzRP
	 rIv8KcDnKiiTr1gUf+FspWleJp/N9aR0btkEGc+qfTH28Wbgtj5YWZgE7ccsobRcR8fmy
	 waZLan9auipNKdJdZQuPXNWAuFDM34CkcNkRD/6ARXqtoJSxw2Gab9igG4c7rG0y/4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="S/GlSJoY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5771A606A322;
	Fri,  4 Dec 2026 12:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S/GlSJoY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C479E1F000C2;
	Fri,  4 Dec 2026 12:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386794;
	bh=qwebRnjQ3ivRALBwp40ytfVo3DJQrdIGXIpCxDTCG5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S/GlSJoYZvr5qc+7juwEYj9Mwr59gb/Ykf7YEykHyQF34hfxjvF5xLy/rwkHK1GYa
	 4NWInWjUkSNfq18U6OCwuqsR7DcE1OR9n+NGU/21IrYTF5+TFXNZIvcrbUGuV5wg6H
	 RokzsEBffzVFAGrxIr4u7wmtNnlpp0dcug3YG1Zs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 1077/1167] powerpc/eeh: NUL-terminate force recovery input
Date: Fri,  4 Dec 2026 19:08:24 +0900
Message-ID: <20261204100730.249425226@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

commit f294ebd827e7a2b831b1eef4aaf437f07b2c235e upstream.

eeh_force_recover_write() can fill its entire stack buffer from userspace
and then pass the unterminated data to strncmp() and sscanf(). This can
make the string helpers read beyond the buffer.

Reserve the last byte and initialize the buffer so every accepted input is
NUL-terminated. Propagate copy errors before parsing as well.

Fixes: 954bd99435b8 ("powerpc/eeh: Add eeh_force_recover to debugfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261029052948.2525048-1-yaojiale02@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/kernel/eeh.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/arch/powerpc/kernel/eeh.c
+++ b/arch/powerpc/kernel/eeh.c
@@ -1647,10 +1647,12 @@ static ssize_t eeh_force_recover_write(s
 	struct pci_controller *hose;
 	uint32_t phbid, pe_no;
 	struct eeh_pe *pe;
-	char buf[20];
+	char buf[20] = {};
 	int ret;
 
-	ret = simple_write_to_buffer(buf, sizeof(buf), ppos, user_buf, count);
+	ret = simple_write_to_buffer(buf, sizeof(buf) - 1, ppos, user_buf, count);
+	if (ret < 0)
+		return ret;
 	if (!ret)
 		return -EFAULT;
 


