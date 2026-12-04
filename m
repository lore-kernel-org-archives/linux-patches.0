Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381129;
	b=W13bEjdrS+LhFf5IXswXZ1dWcfWDMWEB22xANTak6mVr08X+AXhUDdetn8TkfGWF+TRS
	 wXfIs66z8x6f6TCFZQ99bc9EmJtEN9oNdLuXXfFLuFPv2mADmh6lsUrJjVr1fcr8+UWdO
	 E8r4FgYncsG7k25MUGYksg1viJ+BfPD8XGeEZolndIrTMySkMTNtcqPu3XzeSVPEol978
	 3vHlvY8n1pk2JGBTYdCH6icFHrYxeTPbU5lWnTvcPu04LQLGdlu87Ys5IDPQMV4dLIFHI
	 ouETuAkWK51XHPYruVXo63eJxHsjmwdteGyU/gVAzgGDBR5aZsYhi+IURZZQ4/hYnIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zgJAFNbMWsHfxOoxmLfq86apt+KTXaYJ4y3Zk5A1Mws=;
	b=3u1HKyLnb48rP6GhxYpfCbVvv0SN/jUIchTp3KKve4L0eb1wcmD6AWEY7AlinlRDjdMG
	 qyx5tItuObP+SqpJnCO0sNfN2b8VU48tgh9K+c/+HEl9pMfOJoKv7N8ruvB6uAXftNEVf
	 QQUFSCCgWPH9MguzKz1m3XxLJLnkB5I8PVtqDpuSFQhyA0Q57KPeJe0z6nDS7o1x5/0GL
	 UTtiJ68zO03rfM3vSLG+98OGkoV5dFD94Abf/gOePdef4LiWTiIW6zSLYmb8z+XqJ+M3I
	 fFc/Fdx+NoCEgaK6nnKkklnkqmML6qSRPHBrdmhyyYQQ4uB40y1B7v6OgJ8s0S3QXUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kKo49b1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1C9606A330;
	Fri,  4 Dec 2026 10:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kKo49b1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240331F00897;
	Fri,  4 Dec 2026 10:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381129;
	bh=zgJAFNbMWsHfxOoxmLfq86apt+KTXaYJ4y3Zk5A1Mws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kKo49b1PByIEfX3K+UoHKr4qWMM0sZgBws3d4n+YKRk5E4Q9ElUA+2kdpo8Ud3uJu
	 lQaQjVGRmmCfIeanxQBdpg42to+VcLVGA9r8sHyHc79M04NV11Z78Z3Iftyu4r+M+P
	 54LbQJT2QFsUqpwr8KE6cqoxKXQv14dNzDwHCG7Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 7.3 569/742] powerpc/eeh: NUL-terminate force recovery input
Date: Fri,  4 Dec 2026 19:07:13 +0900
Message-ID: <20261204100650.258615423@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1728,10 +1728,12 @@ static ssize_t eeh_force_recover_write(s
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
 


