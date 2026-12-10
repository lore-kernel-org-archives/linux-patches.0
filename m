Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913167;
	b=ZNdB959M9zNEjAkuuIAMAJHjUKJl+UlxE7qk3eUs+6y/zVYRu1kI/+LO5cpXPd0LKs0m
	 aLEhlNiHvEcWTEfJSAAJdb5ZeHscb4i0dMag0zelMtbKbnlhKEN7NmGONZO/EcW0iKSAP
	 LXvnA6jbTK2uimU9EFzJXzGnBsJye3xHsuBlRJP4l0ow0rnKbHdfXDRBUaR+mjR7GqtQc
	 IzESXXlLUpasdvXqJJHRTLTWbwQPRTxqEW/zWvrI9FNQWW7nsP9Gsa0u/Zh+3oRCkZnBu
	 lcaUqEg67eDhV27Jv59OTiEmrqR89yjen/wzMBZ8uhNzXrQ0DU8qOEXZXnY+f3CqI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QkYHcCMDjE+PE+s2SnV1DDkP581jJ6TiN83sdYLp1dI=;
	b=ptstKSXBj21DIjvlehzqxb5vY5VNGORyfqbOfRuTsAT7aM14fOkB8hgMbc16Gz9oRdr0
	 7td8e4+zSv8b5gSdoBkY0OWEVdU2GV3+Tvvai9GwZMClYnlHPUYAf+3ngaALjutt/DEQt
	 Ow2mJ5LbNnl/Aa2GdIYV6uHP+D4+QHyyqmewqh0rzrs2diGz1mKu+KYXgCyUj6trouaFc
	 Y9WtKJViexGDuH1HfnJeGup1Eu0P/VFXoMwAcNN34BeT+eGXLMD7s+vYta6nUmwmhsue+
	 ImjZL0kGje13AZfMDgITiASnpGW6AUyy6q0Tl3dQ00f5C3BxUcUYLcM2FHNGFsSkBWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KMmmuBCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12AD606A31D;
	Thu, 10 Dec 2026 14:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KMmmuBCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5073E1F0092B;
	Thu, 10 Dec 2026 14:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913166;
	bh=QkYHcCMDjE+PE+s2SnV1DDkP581jJ6TiN83sdYLp1dI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KMmmuBCejTTOISWkLFcwiWzJh3H7sE1yHjZxvqduq7uFK4OJDky7wEXrHP4zgkrfl
	 OKpUGp77dmvKf8iN40XwAhgltZyitZONq6ZoeM2dnSuqBvX8MYWQ82Dts10qQOGLw2
	 CChnSafg/CiAf7eunzqf/b9atGs2jNFi+YwXayMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 417/588] bpf: Check the type of R0 at the exit of a struct_ops program
Date: Thu, 10 Dec 2026 14:38:09 +0100
Message-ID: <20261210134042.566756534@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 38a178ae2211b..a7fef5fec5ecb 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -17806,7 +17806,8 @@ static int check_return_code(struct bpf_verifier_env *env, int regno, const char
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



