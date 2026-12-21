Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869523;
	b=hn+7/ATQbNraSFEwd7AloF3yLwiGlHK1WlriiyDgukPSY84Tr/8anUfxPbJoS376Y90Y
	 ufdBE8QWFfq7noASk5J9C06utUy7622miZJXmLiiexwazYKP/kLKa+ebz42ldldC0NAY0
	 FAyk1++6tAvmxOaklyKlTAm8k4EfLtHV0gtUMi1K/ZkCJYpdhRZpRu/s2eJpBfF+eHbfz
	 UhsJNmnrb8bQjbMZKjCkEMWecWdsvGXzl2YZ9cib0ANl75CZf5nlu60qvnQt7jCesPnXx
	 QQurY/zVTLhiu1YOy+ukPz94I+aZbo1x4rtfz5AYsT3ZS3Oi+Zkx254FkbS4R9PB/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+lFVjuXK71b8bFDgVZZxcPkONP9kFD6gmAQcBIMQQbo=;
	b=yIlp7KcF9hfU3ihIQUujZn3X1yIiEpxeih+57Str7WXCF79ssoA6bvZ6P/lzrvXrEE3N
	 C/H+G48Pgmu15PobRto5T/VuKfVF3d0GaZ8ioAC8DpVFechPRNQ0zwiC22ae7u0qwhmnx
	 KeSPCvcYnJDXi2nAuMGLICFtMCRQpVYhCakbKgFXYP4jP4Ln5muAOPDNEKLe3eDlI74bd
	 KdV5iFCfJvfeqKGP/UC25xO9clwKff6sDOfD5kUbb90pWr/vD0Yck9T5yI9cM8Xtr280X
	 pf3B1QY66Q7ZXWQk8Q4MiaC7XJPFUPnSh0JIhfkuh0ihwW5lFVtu9DVTTgeEAkc5BJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcbQkC7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7855606A339;
	Mon, 21 Dec 2026 16:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcbQkC7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBC81F000DB;
	Mon, 21 Dec 2026 16:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869523;
	bh=+lFVjuXK71b8bFDgVZZxcPkONP9kFD6gmAQcBIMQQbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VcbQkC7h8PmLRPXrFiRrtlnE0DlXzJZS7M0p0g2+Q7y67Cw/TTa2v75uw3R73KXD5
	 +W44s10NwmGTD8Iiu+nO2g+MM5ZGO6EUSladLwRfu+8Rc7OhB3Th9dQcmYnYigzNVp
	 AohPlp+xRuXJQip9yrIcvAus23N/gsK9sE22Xias=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sven Schnelle <svens@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 6.18 068/336] s390/kprobes: Ignore exceptions from user space
Date: Mon, 21 Dec 2026 16:50:09 +0100
Message-ID: <20261221155104.906089013@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
 


