Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380550;
	b=u1zUrNqqRO9a60Fjm249KUb7UkCPCrKuWJ5HfHY/BQShEduI9VnDmaQXrcGVPYLFin8j
	 xdXTX5MVMl//f0CKlfNda5W54KjEQ6ixPK0F59W2eA5IKLbz5T+FG+eSmzXbyM7dHcCoY
	 mxv/x8ZGPOajE/k+i3j6AmnCe/zmiMM3uYNkwmFe7OCRKRaMGTFhzDuKSw/mZW5wYeBFu
	 cj6bTUey7xJJud44HK/2+Twoqs4unVTvxOK5o1YZ3VYgIlJKkhqJHcsOLRp6g9ObRJTaf
	 QU8+PZ5RLOIkySbRLYe43fpxfL3NTkk0m6b0dh+F0f8OWqHPade3YdxvmZVQx0GKLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y7Dx+DNAdh1nOZ1KJo5nB5rRSdLsMyQKUxQ+WGKBl/I=;
	b=vZe1mJKL8mTN8mMSK9++w+Uwy1BBtDBdO8/WLf0qkf4kgPMJ+zkfEDoLx9aulrfbQSko
	 IXRm9SQNz4ytqgS3S9udSauqXNIkeZwbG0yJkvZ0x8uKR6nP80TNHVnkqGoHeTMcIfMJ5
	 ntq269+G2Q3ol1LF+auCf18mZTnZOD/zy8IfUGxA6/4nTmD7mhd/IcDsWJtImKNL3+08H
	 VaaJm9i92Njw6PF/vOM7rXIzDtAKstxAY3LL72Bdt8x6D4Ff2QJ+ywQBR6d4V+QL+WeZh
	 bCKihU1I2rxSogOySrVZj0e7LGguvUnPFCkMfjR0e+ZJcRv4nLdc8mFN040o0KqtpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=00hvg3Ox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1718D606A680;
	Fri,  4 Dec 2026 10:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=00hvg3Ox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD0E1F000CE;
	Fri,  4 Dec 2026 10:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380549;
	bh=y7Dx+DNAdh1nOZ1KJo5nB5rRSdLsMyQKUxQ+WGKBl/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=00hvg3OxKCIX0Iiin2DJ7RjvUpviSKdtjSv2prhqCe593VGtsexQy1lbVI5Etcptt
	 T8BViW3CiDaxS+U/aA1HnjBMh3S0YhDasU9AjEZw8i5151huhdr/s2d8EJkQHzzY7s
	 ZDJvgWUcYGtuAvkx4WUD8/7gn5eNZvH+UGbRsaQg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 323/742] bpf: Treat NOT_INIT as a pointer in __is_pointer_value()
Date: Fri,  4 Dec 2026 19:03:07 +0900
Message-ID: <20261204100643.603645046@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit bbe2012ece4a72d4917dcc9b3461f7573a66c418 ]

The blamed commit made __is_pointer_value() use is_pointer_regtype(),
which is false for NOT_INIT. mark_reg_invalid() can set a spilled
register to NOT_INIT, and check_stack_read_fixed_off() must not handle
such a spill like a spilled scalar.

Go back to the check for SCALAR_VALUE.

Fixes: 1f737e46ca6a ("bpf: Remove artificial limitations on pointer types eligible for spilling")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261126033816.4124847-3-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a65af36e2b1c9..ec3e02ae6b98a 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3463,7 +3463,7 @@ static bool __is_pointer_value(bool allow_ptr_leaks,
 	if (allow_ptr_leaks)
 		return false;
 
-	return is_pointer_regtype(reg->type);
+	return reg->type != SCALAR_VALUE;
 }
 
 static void clear_scalar_id(struct bpf_reg_state *reg)
-- 
2.53.0



