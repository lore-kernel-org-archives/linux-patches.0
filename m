Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383699;
	b=uDUZCbaAVA5MybSAAy9xssht6rYHqH8dECbQOUZpx1hiKu6/RcNHyj6IS94W4+03ZgI5
	 fpntV+AbpClC9kAoYT2B0sfKaoXlQ074Eyr3Aiyuu35M0wXW09woQi84xkgdlcZ4Z/N09
	 YUc2aFgqWeYMRPY9xLZswjOKmJehjz66Mxo/o5zzVRW7BMja3mfYOXobfHasGMrjwfo64
	 1dfh3niojSSi3VDfxFkbrXrEZZyVbcIsaqAV+0mQYqs+nI0l/n/VNJplqezCChmAArYIC
	 aUONyCSXhUcSkt+0/ZPwy40q4rueoD6ne0nRGAvGc1956mF9tGW+r/tQb6J644U40Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M27FW5LP5Homr70o8WJb1yML1X9CYxxL2oAdd0llBQI=;
	b=Uhc/zfBG8JdN2R7MGpCiacXsC2ItGnZch+H3LcgHNkI1rbrVMWMDpsawDQfBX1imS6S7
	 d7vylNlpa75w6ZTS8IHyTYs9+RPxrJ5v6CjLtKV+xLHFF2pYvkHRNQpZWZzAoLC++tQ3d
	 3bCjRXOaZO6OyztvmLMwFYFoKCMNSJif409hziqmoGABRwkEUD+8HVAn8LjCtaaq/jaeO
	 OerpztzwcFOciRUDiRQCEWcqJL23pU1Zw/4oZt0lUvysVdwtGZ4Qd9D0DUkdy5zbORdoC
	 VR5XOZou1sX0nv+3wr/hU8YA4bhduGisTGvo81Y3VSVsipRz3y53pIVHP7p4br5FMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGMJmOjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAE1606A322;
	Fri,  4 Dec 2026 11:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGMJmOjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F82F1F00897;
	Fri,  4 Dec 2026 11:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383699;
	bh=M27FW5LP5Homr70o8WJb1yML1X9CYxxL2oAdd0llBQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bGMJmOjZ6YNt12s4MzkoIoA0IveX28AXw+0dhaa/CAe3fF7BbyCeBnNOola45FnZr
	 mlWItCLejCyBa0r++25z4Fdsn3TK5/Jh+d+zYrM3v1mGLhmWRwDzMdkD5DL+F6hYt7
	 PZt4GfMyeC5QMRoBqXe4sofhNi1bMQDG/DZhmJYA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 335/555] drm/amdkfd: check CRIU SVM priv data bounds before allocating
Date: Fri,  4 Dec 2026 19:06:18 +0900
Message-ID: <20261204100622.682916447@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
@@ -4112,15 +4112,14 @@ int kfd_criu_restore_svm(struct kfd_proc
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


