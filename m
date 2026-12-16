Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441143;
	b=2DOt87AOvExEqenQuq0JsszPaIh/q88irYq87rkFZLnw2LDGPpIEE77nnxno465s3FU9
	 QIXOhjCoE4Bkm1MOHx/eJ3W5fOxVJ2PThAZ+9S1eoLkKDi3Lszbu/cxgQ9+4BAT36yaGX
	 7sk9CTIQlk7yWAhAUhvPzsy0dZuhTjiK4JuwugI1SFP+fs5THJVI+yEzT4OAMHIhZDiBc
	 UcWkxBrz8nj/8Ng9ZLZ/neQw4h/i77+HllhVr5gCPpitCJ7DGveSelKiItt9dk7bzRKdU
	 KKwJnDt5RmCp+a7EcrtK7kps42DGYZfgVHQq3XRPOIxulnIffZkYkv/k8aklMwkYElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFaKrdtk4gcNDbqWxjv6xl9MVG5Quqlgxm4oHLPbb3I=;
	b=s1uc+XpB2P4nTV++RZe55ZUwyPuyEafkAwgm4VvBy7qEM+yS9ySSS7kpK77PSYrZtnkJ
	 gXiXUkW7xQwntB0UMnxUHYwGSIqeP5aomv/GCCzG39gl6mt3c8+Jq43WX3NWXAqev3V6E
	 naxS33dB41MdPCjXWJJq+TBSCrAgv17sEVpTCjdB1fOi3ut5zM2tw63VRe09Hwl0eQen1
	 xi3mqBe4pAvnpHW+vnbE2FXLit4G+yCKDdcoGjhWjtW0To1sCnNQwbbt37/4QO623G5G1
	 pwjXwrtbFYxqeh2jEUwU8rFkY63A93raQAgBt3Pmuh8LDNz87Jxtdl+pimzEkh8ze4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oUmV099C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A59606A320;
	Wed, 16 Dec 2026 17:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oUmV099C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302B81F00936;
	Wed, 16 Dec 2026 17:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441143;
	bh=jFaKrdtk4gcNDbqWxjv6xl9MVG5Quqlgxm4oHLPbb3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oUmV099CRN1ZNe/tSKZ09TdoAiNRTzfOdtycj7xHfNTVJBLfXJyv5HF4eJrhmhnl0
	 OI0fkg9Y0qLLtVVyCBzBAKusl/HtX8m9Y1SdNZMzxa1F7bLJpFiYrSrNRTBjYfywDo
	 MK7vHJyH9xfaYvISI2Rky7zejzDV3DpKJtHJg8Hs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	"Ghimiray, Himal Prasad" <himal.prasad.ghimiray@intel.com>,
	Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
	Tejas Upadhyay <tejas.upadhyay@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 320/747] drm/xe/oa: Zero OA buffer at allocation
Date: Wed, 16 Dec 2026 15:46:30 +0100
Message-ID: <20261216145314.596218620@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

commit fd8662823caa114a63f07222d2aa448f6ac5e864 upstream.

ttm_bo_type_kernel BOs are not guaranteed to be zeroed on allocation and
may contain data from previously freed pages. Since the OA buffer is
mmap'able by userspace, this can expose stale kernel memory contents.

Streams opened with DRM_XE_OA_PROPERTY_OA_DISABLED allocate the OA
buffer without calling xe_oa_init_oa_buffer(). Zero the buffer at
allocation to prevent information disclosure through mmap.

The existing zeroing in xe_oa_init_oa_buffer() remains necessary for
zero report-id/timestamp detection on enable/re-enable.

Fixes: 392bf22238ff ("drm/xe/oa/uapi: OA buffer mmap")
Assisted-by: LLM
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Cc: Ghimiray, Himal Prasad <himal.prasad.ghimiray@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Link: https://patch.msgid.link/20261006020314.2711762-1-krishnaiah.bommu@intel.com
Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
(cherry picked from commit 126c4c5388f9311a390b9b254a835b0cf0f55331)
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
[ adapted to 6.12.y: use bo->size ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_oa.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
index 58af9556bf2cb..f55cbb52f6dee 100644
--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -869,6 +869,13 @@ static int xe_oa_alloc_oa_buffer(struct xe_oa_stream *stream)
 	if (IS_ERR(bo))
 		return PTR_ERR(bo);
 
+	/*
+	 * ttm_bo_type_kernel BOs are not zeroed on allocation, so the buffer can
+	 * hold stale data from previously freed pages. Since the OA buffer is
+	 * mmap'able by userspace, clear it here to avoid leaking kernel memory.
+	 */
+	xe_map_memset(stream->oa->xe, &bo->vmap, 0, 0, bo->size);
+
 	stream->oa_buffer.bo = bo;
 	/* mmap implementation requires OA buffer to be in system memory */
 	xe_assert(stream->oa->xe, bo->vmap.is_iomem == 0);
-- 
2.53.0



