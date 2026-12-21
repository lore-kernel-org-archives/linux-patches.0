Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868721;
	b=5oyrHOgXqWYFEwMz2doZNZK43BsHZujOgaLjIkk2Clj4qRktTF4v/HMBwlSLKIbo0yT2
	 RsdehEMgju3IXpIMZfp40x/uzpDBhl2wU6+oLj+3jFO7ZUxTyXd2rNZDPVGiuWhcOnhKx
	 ocD4njz1qnCmOvC3a+J8Y1w5MID4HRQ2T3XvenNv+CmOtbC5rLty+lhMko+xQbz8UPksJ
	 IK/FHFneNVk2rPiQ7qMqLnB5jCb/B37VGk1fo5l6/tw9ycqbGkOLFlJ/61tuZ494RY4ha
	 MUndYoUx/Df4rKVkKa6beLEkPq7QxfxaY+cLWl/7hSKc77iVaS5Def6bUkzg8qcdBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCAUCDp/nN5cy1Ahrrn8Y+hCSvgKpQR+bv0S0daQq9g=;
	b=A0ht3CUQfq7weTdB+l3p/aA/IyTbYyi1HaiIQMcqr/1svfVCEG6Xqe7C8XUI2tM0PQDq
	 IDQ2wZJDX8Y7iKKQlWN7LX2U/ti7JCdZpehqkoLhnK0BNn5WOr3DElZru1Dst54pfgRIu
	 6NsCN/t2nADx3eOtgYQWpOVpj754OCaLYONm1a08Axs/3mx622Y4ApGlbUh0hXo8VnJQJ
	 gu1ymlUwI9e4pLJHop6t6YwvVfN6oxvOAuwtL+dev/JV0P5zFaHNZNGtKxR3pvue+eGsV
	 riKs0D8hv/4bzpS5uKXh20ReFFO2EiVk7VmRIzC0kjU38pFAZQnPZ6r5kgDLF7ey3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WCnkIrnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866E4606A333;
	Mon, 21 Dec 2026 15:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WCnkIrnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4BC11F000D9;
	Mon, 21 Dec 2026 15:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868721;
	bh=zCAUCDp/nN5cy1Ahrrn8Y+hCSvgKpQR+bv0S0daQq9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCnkIrnSN91XfJW1polzd+Fi3MXZeQhc/Sx31PTf9CSKB9H/+2ZL6zA97ZaI3hTix
	 hELuTqisHGyFhXmTmxfrQ61Q9qkXCSdZ10SyoUNHHXBUpzCsDoMWC+h58rLtp/dQJC
	 RasKhumoyN9DaDtR8e0dzr+nI7dGlLIyWHznrFDY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 7.3 109/359] s390/dis: Mark insn_length() __always_inline
Date: Mon, 21 Dec 2026 16:50:09 +0100
Message-ID: <20261221155108.597986321@linuxfoundation.org>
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

commit 5db7715ccefe8639a631f19c795f0cdc833261e6 upstream.

insn_length() is used during kprobes single stepping. To avoid
recursion, mark it __always_inline.

Fixes: a882b3b0676f ("s390/kprobes: use insn_length helper function")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/include/asm/dis.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/s390/include/asm/dis.h
+++ b/arch/s390/include/asm/dis.h
@@ -11,7 +11,7 @@
 
 #include <asm/dis-defs.h>
 
-static inline int insn_length(unsigned char code)
+static __always_inline int insn_length(unsigned char code)
 {
 	return ((((int) code + 64) >> 7) + 1) << 1;
 }


