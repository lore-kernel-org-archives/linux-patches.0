Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386510;
	b=SpsdBjJYfVyzB2W5PgV8N1pR2UUYIpr35Gb39pWTTJLNyQN7LE0NKBBktpND+183/T63
	 1OiiWaaA6UyEwtDamDUZodZbynufQJybh9DxNW6G1AksYkSTFtOuOjsfpUvjEz1jNcuLp
	 oOBs0RAuMweuc3JsEFH5Y/oTAXinERfBz0Wv99NsT018p/xy2GWU67LpgkdO7u2h6nQFk
	 QLpFceSmixGye5AaGS5fcV35HekL+3hm360s9GY8DRFUmcqh3unjDRwBjQPU361ZlTwaO
	 9JLkQoaWouiSKk3Iz6/pbsL32H4VH+iAdKReDUu86szmuAir9Z1u+px9v8drZSODJsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6l+tvjuxDMdG5OQLWetWY9C4UwQLPIuNo2Gp/Ah9LRo=;
	b=cBeaGvDwe3uTGTHe1N1EhY0o/M6BlLLMGugtNfYRrNaxktoS8kj9hjK5a0Sl+E7F1LPY
	 KQtpa8IIQV31KuOV5BhXnEUa+bllcR8fU3QDfCPf1DtZ5mCE41MeJ4JSiFX/MZlQkWAvQ
	 8syGlgGVa9IXLg7kEZJXQCCpcPcSuIiTrmYf91o42SKpjFcG7d8GR/Z32JtsEL1aFC+71
	 JppvSL7VusU1fTvYvZUFZvfe+DxhEKLEdKzNGoM6BhiZV7XafrtO+wwImaQJo1d3cxmE/
	 EHpK3s5sigfjIg9EytXHD7zagupoGGOPu2uQUhpc8WCs63Ic1lTG9IsEyVQ4HBX6cHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jlbzH51P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63616606A330;
	Fri,  4 Dec 2026 12:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jlbzH51P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1CBD1F000C2;
	Fri,  4 Dec 2026 12:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386510;
	bh=6l+tvjuxDMdG5OQLWetWY9C4UwQLPIuNo2Gp/Ah9LRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jlbzH51PZUrVrdDjw2j5VDHpJ2aFGwiSNj0RoIFxrldEjS8XSlHMI+0Ik8RzXMQW3
	 xwrnLJ4LyZEc+MVMJhClFN2c+bvx1T4AGqOmBq1MFDHWb+WQ9gR+iJpWO1B++o9i5y
	 pRboKJY6//MHBPd4keMjesVv2hoADkH7EOfRWK88=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 0994/1167] drm/amdkfd: check CRIU SVM priv data bounds before allocating
Date: Fri,  4 Dec 2026 19:07:01 +0900
Message-ID: <20261204100728.093975299@linuxfoundation.org>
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

From: Perry Yuan <perry.yuan@amd.com>

commit 732239b002678d8c534503f52a16afc310095523 upstream.

kfd_criu_restore_svm() allocated the per-range metadata before checking
that the range fits in the user supplied private data buffer, so an out
of range offset cost a pointless kzalloc()/kfree() round trip. Do the
bounds check first and return -EINVAL directly.

v2:
- split the original patch into two, one change per patch (Yifan)

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 0c3caec1161e458092364cb448e5bd165a26dcdb)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3977,15 +3977,14 @@ int kfd_criu_restore_svm(struct kfd_proc
 	svm_priv_data_size = sizeof(struct kfd_criu_svm_range_priv_data) +
 								svm_attrs_size;
 
+	if (*priv_data_offset + svm_priv_data_size > max_priv_data_size)
+		return -EINVAL;
+
 	criu_svm_md = kzalloc(svm_object_md_size, GFP_KERNEL);
 	if (!criu_svm_md) {
 		pr_err("failed to allocate memory to store svm metadata\n");
 		return -ENOMEM;
 	}
-	if (*priv_data_offset + svm_priv_data_size > max_priv_data_size) {
-		ret = -EINVAL;
-		goto exit;
-	}
 
 	ret = copy_from_user(&criu_svm_md->data, user_priv_ptr + *priv_data_offset,
 			     svm_priv_data_size);


