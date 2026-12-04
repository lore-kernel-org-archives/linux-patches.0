Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384725;
	b=VGdcPTvWFM4noJD4pQuBJVuQSlCjWShcrlU2ddfdsSP5MDDqryxZuMM4hHS7gawwxgzv
	 bB66F+vqCKmBfvsvuFYCutA0N9meU+oWzgU8sN12ufKr4ybxnQRwVAL4Az0cRJ2nIIaBB
	 p+CPod1vSOMMJzkyx7FXYYUSD2KUXRFJPK1nKKX4eat1ECr2szaSAt6i9Bpn+ckmDytL/
	 rF/VMr4DGMqsr1i5ipNxpSoMWQ1lARTGnqiprTvcY3GlbJiPd9c+AExMdzQK/PqDSTZdt
	 iJy8O8ILBf3C6r/w2qocV6ZIpaKiz9pWR5p6LN2HWrYpLpaDyhOEYGWyrV2ATocXyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UO8jeAHSxvWszFRZYlp90Dq7ufAVxiyDAKX8usuTDRA=;
	b=2488teHKQkFeAIqdXFpcVLCBkHVOINyDP+e7GzM8tstrGksYrVKu+yUuOfAcy7M/SqkD
	 ted7cP2+5h+CCcYkJyI7SAkwj/hC6a8/JCL0fzoGORznqqYbwFe1HSkJBxzGO8KRHGuJV
	 Qx9tswxIfdW0ST8fRz5VucPepyNFonWFNuo2W6gr4mjRwG385yGRxvoBWG5sNMeiNiDUL
	 8jgVuHp0Mz0JVXQey7G556APuH28Ffysx624BR1rd//4itQk2BkuxWbcrvWdgBAYq4pJw
	 088dmAu8cJaR+DpoJUJS4NmFN666ulf/VLRl50u/FI3+5bJwfDNNRA3psSTltVWjINw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a9sL2l2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF89E606A32C;
	Fri,  4 Dec 2026 11:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a9sL2l2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0A01F00897;
	Fri,  4 Dec 2026 11:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384725;
	bh=UO8jeAHSxvWszFRZYlp90Dq7ufAVxiyDAKX8usuTDRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a9sL2l2bZ8z+xW6xvtixGFKGxxWNvyd5XxtCn3ytRm38RZocK6Ag1G5O6b3R0ZsiY
	 q5laDootcwdPY8GLyv9JbruZtcx7gxU8gK3jylmCaybBk6JGLPFUqnjQXJm5kOASPA
	 yF2FGs79p7uZJ7JxWb+xi8jWH4Yf7YRAZTn68LJA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0266/1167] docs, kprobes: Fix bracket
Date: Fri,  4 Dec 2026 18:54:53 +0900
Message-ID: <20261204100708.989279886@linuxfoundation.org>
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

From: Manuel Ebner <manuelebnerli@mailbox.org>

[ Upstream commit b91a5c16996d089cd07ceaf33b5a621cb94c2c2f ]

Remove needless ')'

Link: https://lore.kernel.org/all/20261112085511.690900-2-manuelebnerli@mailbox.org/

Fixes: a1dac767622c ("kprobes.txt: standardize document format")
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/trace/kprobes.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/trace/kprobes.rst b/Documentation/trace/kprobes.rst
index fc7ce76eab655..7f61c2dc56913 100644
--- a/Documentation/trace/kprobes.rst
+++ b/Documentation/trace/kprobes.rst
@@ -31,7 +31,7 @@ can trap at almost any kernel code address [1]_, specifying a handler
 routine to be invoked when the breakpoint is hit.
 
 .. [1] some parts of the kernel code can not be trapped, see
-       :ref:`kprobes_blacklist`)
+       :ref:`kprobes_blacklist`
 
 There are currently two types of probes: kprobes, and kretprobes
 (also called return probes).  A kprobe can be inserted on virtually
-- 
2.53.0



