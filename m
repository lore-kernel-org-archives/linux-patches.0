Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868729;
	b=Jw1ziB5aZOloOGwny+Re8hgDfH0UzUNPmFwTbyhaUzOQWNqXchbyTRHafhbXNcDs2aEK
	 eVlqDTm0E2stmI7iVD5woC2OMu1GkcFgZg0R6Vo1UHeqnMSt1lSVMRXr3WbmfJe6wXmv0
	 uob95wSfTY8whmfkjvDMfn9bq0yX28kiBgs0epb5iIgy4QgX2IZp128/IMIXGQhmgh0hW
	 em0YDwyhhozULPP/Pd9IU3+aBzOSlcVqqiFTZmKt5Up3faW4X1fSSwyvGzMn6XlmOR06Q
	 +aMIt3eCQdtwC2yrgjF0WMLh2uCNZLqtiIz1EFDRc9JQfHK+g+y4KrvbQq1km+ZeYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S7b+spg83kGfBr6xzhBWJgl5B7iGpSz1M0Cb/iJg7kI=;
	b=5H8iNosDi0jxv5p/ucydcVrX7wl0W1KkiW1cRdLk5bSl6yDF2YXLbuwpGX8Lxqk+Qpkm
	 b74wPlXCxw6Vyh2baZvQHhmo6aU7nWR73CGoMXLHwJ5YG7OgoiLeHd3TXnA5TXUcUA7vv
	 foWPkppUQ3cbAE+QKurU6LhKJw3UURaEew0iWR/Yg2WFgqEG5V6koM0TfKzPNv6KC23lX
	 AMhcZzZNL6MTwbs5qf8E9mVKE1oxU0aoJc4n1If6lvJU/xa6Vi5wU3tZwzXjWIl3QrtRK
	 /EwTV/ORJxsQOkCXWJGVYIccfndZF5HNMfSZAz/xQatbwS7cUwp+yE14kBc1vPf7KMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f7PfMwnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A3B606A31A;
	Mon, 21 Dec 2026 15:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f7PfMwnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6F21F000D9;
	Mon, 21 Dec 2026 15:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868728;
	bh=S7b+spg83kGfBr6xzhBWJgl5B7iGpSz1M0Cb/iJg7kI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7PfMwnArHaOJMe19GpfS9bDGmwTLIjOLSSFbeTB1Vi7dbgmmsw2M43IrxoCEwLzG
	 eqMwK3PY7ruLzxt+oycU3KI2AW5mdzPJ9Fl5Dhe0Udk/9zRotoctxN0mafH1ablcb3
	 ZmvjiwsuiCMGtIKjVm1/Vou2H03oaxPM/NwkzI3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sven Schnelle <svens@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 7.3 112/359] s390/kprobes: Ignore exceptions from user space
Date: Mon, 21 Dec 2026 16:50:12 +0100
Message-ID: <20261221155108.668688453@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Sven Schnelle <svens@linux.ibm.com>

commit 10d9c52ff957fbafe57b7991d6b20b83b3fe68ae upstream.

In case user space executes opcode 0x0002 from an address that matches
a kernel kprobe, the kprobe exception handler assumes that this
exception was caused by a kprobe in the kernel. Add the missing
user_mode() check to fix this.

Fixes: 2a0a5b2299b9 ("s390/uprobes: architecture backend for uprobes")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kernel/kprobes.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -460,6 +460,9 @@ int kprobe_exceptions_notify(struct noti
 	struct pt_regs *regs = args->regs;
 	int ret = NOTIFY_DONE;
 
+	if (user_mode(regs))
+		return NOTIFY_DONE;
+
 	if (regs->psw.mask & (PSW_MASK_IO | PSW_MASK_EXT))
 		local_irq_disable();
 


