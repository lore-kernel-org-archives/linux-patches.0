Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868921;
	b=QUg0n1XBAhpAj5G2ipKddYA/ZR+ramWZbFgl5zNxYvfRrFZUWPPvnkMYjzTzj5EEVD/g
	 Y62Iol2dJCyc6eTE/jjtJ2cfIZdK5ewHWSKXdKIp3K7BoEpDAFDDMaaR0xD23326mdjEN
	 oYheHvNmwq3eBgCB79RedpGPIpfXGgFwAvxfjykZA7SdwM4zOmdTUf9sxF+F98vG6KtWJ
	 eLoMQwaAONUA3OFl3emd31VLQv9FZIfA+F45xGjmmjtfF5ckMcMeByQYVqtibzeKaVpRj
	 S1zuqvFxk0wcayIbACPJdsXtZh9QgOz728TtENNcKuDoieeyD7UVzXuYetCSoZHuM0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZiXJt43WErQZ0jEwjg5i9+0huNBDQ7Ielr+fykEMVc4=;
	b=IUJhT63+SS5/4tSY6MocgQk7IOYy9EnP3rBF+zO6AvrJ6DY7DvfoC2ccglsMqteqHHPW
	 P9cPOq10khoBDVS1jCqbyX0DJWiZDeJauzb3+bneqCJd4K0rjY/Hw4ZYAum0uQWrFOKQP
	 dLdDI3nrwFWzC+ndVfv6Ha9AxoszpWRiSThMCXqNZm4vcB1NXPKfFG52qAhwWE4iFlZ1/
	 AN5brL8VE+/IRbIDhratdNUhKsLyrGG+d+0uhTn4sMKn5XqCoHzB+18gIfTau3OJrFHX6
	 SgDHSnGLv6pmbwqcrEYq71iXEWd1tqyN4Ri+P0EKINeO1Ad5Oep3TwVI/GQfR9N9JMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MIGNu0E6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525A2606A333;
	Mon, 21 Dec 2026 16:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MIGNu0E6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF4171F000D9;
	Mon, 21 Dec 2026 16:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868921;
	bh=ZiXJt43WErQZ0jEwjg5i9+0huNBDQ7Ielr+fykEMVc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MIGNu0E6KZn6NMGNxFuA6AUUjeWn1c9z0R1kb4YHjcSuj1dCa7UKe6tNSnZCq3MhK
	 cvGNhoUwBSl02sZWETAay5YPA9CxMNmPFbVmA+LGJAeDxnNgLfiLI1iQffuMrIUDiS
	 gYEf3hcc20CTBm91ezA7f8BauujebstG7Z/yJnuo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yinjie Yao <yinjie.yao@amd.com>,
	Ruijing Dong <ruijing.dong@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 190/359] drm/amdgpu: clear ring backup pointer on init failure
Date: Mon, 21 Dec 2026 16:51:30 +0100
Message-ID: <20261221155110.488253131@linuxfoundation.org>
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

From: Yinjie Yao <yinjie.yao@amd.com>

commit ae2f68e630bd66053222e7b3400ceed79586b381 upstream.

amdgpu_ring_init() frees ring->ring_backup on error but leaves
the pointer set. Clear it so a subsequent amdgpu_ring_fini()
call during error cleanup cannot free the same allocation again.

Fixes: 77cc0da39c7c ("drm/amdgpu: track ring state associated with a fence")
Signed-off-by: Yinjie Yao <yinjie.yao@amd.com>
Reviewed-by: Ruijing Dong <ruijing.dong@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1fe77ae4352dad3841cca7eba06b14d7e08d4147)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -375,6 +375,7 @@ int amdgpu_ring_init(struct amdgpu_devic
 		if (r) {
 			dev_err(adev->dev, "(%d) ring create failed\n", r);
 			kvfree(ring->ring_backup);
+			ring->ring_backup = NULL;
 			return r;
 		}
 		amdgpu_ring_clear_ring(ring);


