Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383274;
	b=L93nVNFIE8L2JshXvdNtXf7dIiPw5FjdPB1zpPWfz9sNGj/sUtM0ITOCucqj0XxHJ7/7
	 sfjpgNTM7PERk2X44VC9H3a5fr+UInVFVd0EHdvIXkWLZb3mDFMgPlJW+Qvj1sfm24NSl
	 AWyH+n0pTN0c6kf1gHHFoZC8Y9a00VzJbRTrbm6u05f6rnAVidB4UfEQeGHM0TVvrXZqD
	 h9G3HpuTwrL95PeWO0IpfqHVwucN7wMVXfduq4iY1WvFg8oYSpq6g4P7kRiXD3323wGiY
	 gm/Z+URJD053c0cOU5fPSuGWC0PLdb4naTI1JUXjeeV1DV1HM5v0IDlmLz4GjmaUJ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cgKYcHyWAM9sCaQLWPq1id0aeYmPquE+VXnGUxg3K6E=;
	b=NcnLYhyNl7nhev2z9JZKDIguh4+XsoaUF0mRl9HLwj9Dn/9nm5L4d4jSGjUmG+6vrYdB
	 mjIi+DzgSnPtwWaXCo0bcSoBuxqnDaAjREFAI0r6oRYRCi3UzxjXFPmj9o389fGqz9TS3
	 0yd2+Hhlgj9B3C2Y95bToRnaqsyYTHLP5cz8nJGkDPAZcZ3WR60CeAWAVLyzPfgwrk8bL
	 NBoEKbO5lJNCzCVD8qSFmeCWE4w8VY7sCWMLe29idRRC4zcOc7Xf9XudRE0x0ZF1CrxRd
	 6YKstPLDGZIuOmKz7rTuOkfDfBZTdzp91UzsUjzoGDLd+yGs/9k/8tryYcXVnDjuBMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZYYh3s46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AA3606A322;
	Fri,  4 Dec 2026 11:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZYYh3s46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29DE21F000C2;
	Fri,  4 Dec 2026 11:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383274;
	bh=cgKYcHyWAM9sCaQLWPq1id0aeYmPquE+VXnGUxg3K6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZYYh3s46XgxQ0awFEGZPix4NFC6E+YJ+fQysX3gsBIqi0UEfjqqA6yNxvMU47XwFt
	 M0vS3SBsaI06klXsxnnRFeyPzkFucHiNqLPt7Uu/KDkWnMIfKM/aQSUhqvE5wvpKBR
	 cTKsiC2gBFUVgMRs/gsqwwxWmgihZZbSZvejYkoA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bart Van Assche <bvanassche@acm.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 157/555] drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()
Date: Fri,  4 Dec 2026 19:03:20 +0900
Message-ID: <20261204100614.227953275@linuxfoundation.org>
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

From: Bart Van Assche <bvanassche@acm.org>

[ Upstream commit 1e59855738454b14021b64115f0090eafc7526ae ]

If krealloc() fails, msm_ioctl_gem_info_set_metadata() returns without
unlocking the GEM object. Fix this by jumping to a new label that
unlocks the GEM object before the buffer is freed. This bug has been
detected by the Clang thread-safety analyzer.

Fixes: 1c8c354098ea ("drm/msm: Add error handling for krealloc in metadata setup")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Patchwork: https://patchwork.freedesktop.org/patch/763272/
Message-ID: <9671164f87138a0caf5c69b66129bbd6faf932f8.1793044688.git.bvanassche@acm.org>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index d924c0f286058..690530e09e1c7 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -572,13 +572,14 @@ static int msm_ioctl_gem_info_set_metadata(struct drm_gem_object *obj,
 		krealloc(msm_obj->metadata, metadata_size, GFP_KERNEL);
 	if (!new_metadata) {
 		ret = -ENOMEM;
-		goto out;
+		goto unlock;
 	}
 
 	msm_obj->metadata = new_metadata;
 	msm_obj->metadata_size = metadata_size;
 	memcpy(msm_obj->metadata, buf, metadata_size);
 
+unlock:
 	msm_gem_unlock(obj);
 
 out:
-- 
2.53.0



