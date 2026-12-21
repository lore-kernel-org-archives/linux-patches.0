Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868926;
	b=Uyo+y6NiIFoutlB7FItv5sQ4HGXQqbrsVEqWTnqHO2wKLiay3bdytWGdIYL3Qe1TNex7
	 0lhyg1OCmMqeZYlIiAx32gJsR4mF5MybJs+VMHTNwz4RxNJsSWnlnazyQn/i/GcPCgNPa
	 yVxgYRVIoQqSbwpTwptjGSt+oyFpErVgqwPrEjyTFWtwKLCivUoT3+AQHu7qx8s3yt7vD
	 eQeNt8Gxsuf1w1gfIPjxqbyaK3JO5ehAfk5MG1eTWz0N3JzSqkMitsC9Mx+VPKAG8niVI
	 Uguy01WJPOWyq53s43kCyym5fNKZSvWDoZU/LgdjbiFA4R5lX98XUYyyTmqE3oBBK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ol1zSb83GTaFU4ol7MvW3wM8wPva3fFhANtJQPwGUH0=;
	b=tpkEbxTrkp2nYvSB5WNthuoAiLDEz7JIkJqGwHGs+tmQ19rO4pxesmLYOHdJxkhJEDh/
	 v5bhvmRHf+jPZjET1LNOaQqbkju3NOY3pim2zevzqt4SvkFTKsJIBg166dp7JMR82kwyM
	 2T+iKnhdkeu1IrUzklp4bJ/JKUROfUWLovrIFBJiJgyR/jRzV2jnQbewbTF/ZsDK55u9F
	 LGACgerEonUpSeUy5oH9v3PyoKxOgKi1UDMQlASriQtVNJISsI2qrA0LlY+158PQd/wUW
	 y5QaRgwodA07VV1gE4QJwKjhRl7SZBqqxYN7/N73iTJ1fZwaawSqXjUQ6Zw+vSjBcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PmQVtc0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566FF606A31A;
	Mon, 21 Dec 2026 16:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PmQVtc0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79281F000DA;
	Mon, 21 Dec 2026 16:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868926;
	bh=ol1zSb83GTaFU4ol7MvW3wM8wPva3fFhANtJQPwGUH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PmQVtc0fw9NRCYfPhQPpvD9YrO1VK5/aKnJRMQe341irzB++UVe4MeoTdNuGlXrBx
	 CryYFL8d0jAO1k2+OH302NN7OK1ATiqVQTL8jb3OXJnJd8zCjoiYXtf2w/PC0dWouv
	 YVlE4NXLNjkZFBcMfxGB1F458c/5euniVMCP/G+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ce Sun <cesun102@amd.com>,
	Tao Zhou <tao.zhou1@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 192/359] drm/amdgpu: skip ras error reset in gpu reset only when uniras is enabled
Date: Mon, 21 Dec 2026 16:51:32 +0100
Message-ID: <20261221155110.534191063@linuxfoundation.org>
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

From: Ce Sun <cesun102@amd.com>

commit ef3f0c673a9eec71b1a38a18aed15c214f0b875b upstream.

Original logic skips RAS error reset whenever GPU reset/RAS recovery.
Add amdgpu_uniras_enabled() check: skip reset only for uniras enabled;
non-uniras ASICs still run RAS error reset during GPU reset.

Commit 4159a0b23147 ("drm/amdgpu: retire MCA support") caused old ASICs UE test failure:
multiple CE/UE events across blocks. Legacy RAS relied on set_debug_mode
to decide skip RAS reset, while set_debug_mode is now only for uniras.
Use amdgpu_uniras_enabled() instead for this condition.

Fixes: 4159a0b23147 ("drm/amdgpu: retire MCA support")
Signed-off-by: Ce Sun <cesun102@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9b1d13ae325689e75d028ef56b1c8c405d9b9258)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -1493,7 +1493,8 @@ int amdgpu_ras_reset_error_count(struct
 		return -EOPNOTSUPP;
 
 	/* skip ras error reset in gpu reset */
-	if (amdgpu_in_reset(adev) || amdgpu_ras_in_recovery(adev))
+	if ((amdgpu_in_reset(adev) || amdgpu_ras_in_recovery(adev)) &&
+	     amdgpu_uniras_enabled(adev))
 		return -EOPNOTSUPP;
 
 	if (block_obj->hw_ops->reset_ras_error_count)


