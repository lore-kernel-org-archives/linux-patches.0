Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380518;
	b=ySzQPQGKc4qkSSLX9i0d+5KtoQpHhyG1JpzBBCRKQjCocNzUrMBLyIJZJ6rPbHRdKmmG
	 30UvhR6/EL9GuPXT9XBYv6EkLqvVwLppK+kX5sRgU68vXdYwo/WChRQc/VCzTolQRkl2A
	 ogPl7BHIGd6Bg0GmmHAIj3ZbR/hZoCvQqmxXx3T9xvvmctpdqAlv9kk+0FBM8ZNtzf+v5
	 pL4raZAykvN4BpIj8chSz/nNw5d/OBDz4llMLMgqNtKuxZ6HGi0eC5M+qJY63EnV+O1zE
	 q/7IDM5XNo1bOP+t/OumuXQsBaPNGzBhYwcryKzplL1VBjF5Ksu9i+GhAA1B42A16Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3AUXj85MyxMWsoVRcRLukYVmNNLd6vNM2z1ma65apmg=;
	b=i7ytQH4cSWwvmnT94xJghBmeeCRi9cWv5ffeMTyyD2ETtV7DRPG9QtH7IhSKCMdpWEr4
	 JvUZAV7MuOyW02aAE/FiU8CbM9Y3afaV96mkUK0+ZKZRme+B+3KRsBWhEZqg/v5OV6Nr+
	 Y+REFyEaGt457iotU/miz1j/vkiC9VvtG8e9C8rtNuLYoC8uxCF68HBOxfu5fZwytIxkG
	 80KWKKto4Xqif8kVYBsx2Pbg6EPyfrDqvUCxDdhRpr8snlYWTS3ZgPf0lPV6UWeC5b28u
	 SvQdnc1e8SpQvSvf4A5d+0trC99ZiP6jiRFKUNy4zXbgiADG0F6tVAmQf3Lw6WuYZkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JqjUSYGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0530E606A680;
	Fri,  4 Dec 2026 10:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JqjUSYGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5E51F00935;
	Fri,  4 Dec 2026 10:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380517;
	bh=3AUXj85MyxMWsoVRcRLukYVmNNLd6vNM2z1ma65apmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JqjUSYGy2EKwnz6RHCl0D7SNzXDtf8pR1bd4435upjexE2jRs6KqxQO46TARCR76Y
	 KtFZM8e6hIgncvPwmdWBNf/jzE3qasOiO9aSV97998MfOUbz34IKz8FT/r5grUhLjr
	 dUWXKwt974eheQ4690aNiy6mN7LXCaju9VINkn4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 306/742] bpf: Check the type of R0 at the exit of a struct_ops program
Date: Fri,  4 Dec 2026 19:02:50 +0900
Message-ID: <20261204100643.161821949@linuxfoundation.org>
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

[ Upstream commit 65e362827a6edf078ef8f5d34fbaea2ccb6b7879 ]

check_return_code() takes reg->btf for valid when it is not NULL. The
field is in a union, so for other types of registers it holds something
else, and the verifier follows that as a struct btf.

Look at it only when the register is PTR_TO_BTF_ID.

Fixes: 8d9f547f74c7 ("bpf: Allow struct_ops prog to return referenced kptr")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-48-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 2b9ce78fc9e29..073b7594d3980 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -17853,7 +17853,8 @@ static int check_return_code(struct bpf_verifier_env *env, int regno, const char
 		 * matches the operator's return type and is in its unmodified
 		 * form. A scalar zero (i.e., a null pointer) is also allowed.
 		 */
-		reg_type = reg->btf ? btf_type_by_id(reg->btf, reg->btf_id) : NULL;
+		reg_type = base_type(reg->type) == PTR_TO_BTF_ID ?
+			   btf_type_by_id(reg->btf, reg->btf_id) : NULL;
 		ret_type = btf_type_resolve_ptr(prog->aux->attach_btf,
 						prog->aux->attach_func_proto->type,
 						NULL);
-- 
2.53.0



