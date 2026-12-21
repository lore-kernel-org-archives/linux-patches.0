Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868934;
	b=1OMi3FoVLR9Z4VtH1j+n2JhPtVDwf2wo8qnf6MnzCCseU4E1bl8srZH9MP+NHER7TCoN
	 AJo2fIckffB247UtR2YFrKp7uAQ30GxjrU2qgwCwy2NOzgYtSxf7VXUpM0xKZ93NONlRd
	 yYt7USY5hQDqEFbBTK1b1lBtxdpvjugirIkmx81SPHmdrRw/6dFF0hGNFOrO4u3H+nyUR
	 Ye+MQTsln0YXtJsVPxTQ6F3hO7MqL2lmQWL3ao8dvOnpnzsG25Bt/MOYlICuYVEv0ghjh
	 6cClgREcy0q3kGmdWSRXYfJDQ1hBTzmZ5X3FYAVZwyRe6u/NR9mosfz28sxfvumXRXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4RK1WO2ch+q8AsWUBWPJJelkU0qEr84pqqMm9mCvS9s=;
	b=zOWIg8B+LK/PGVVqa0D/UXb+45jdN9Vc7LzGdnjfp4fhHPmQpNDQSwZORL5KJTIRHwvo
	 z9bPkAfVunXmw+/K1mgiqnQz9qgBvoQ+UwsIKT65dfCUP0YuCNRz6H5bPd1Ug5OHiPdPh
	 oYFNKMfFPadLRGDgwo7Bjs/Vxx7wQmnqA3YCH8Gd7PkqaXcKEfSAprfMNEkXvU4KTyBY9
	 3L7Ec1PA8SN5AVADD4mL7uIel6+svi/827lyUr4IqYxPFQLspf+ItXLEQHYE6UzcNAqCS
	 F1aRtnqb141PeN3klpuwdEevivgPsgwpVEwQpvcNIf9z+O0XY664nxoOnlzEudkRRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=weKXHpMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAE6606A33D;
	Mon, 21 Dec 2026 16:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=weKXHpMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453F41F000DD;
	Mon, 21 Dec 2026 16:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868933;
	bh=4RK1WO2ch+q8AsWUBWPJJelkU0qEr84pqqMm9mCvS9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=weKXHpMHiXqJ/s/WTPymXvObi+pYu3PuBTdr/d/cH8raXXmp51wwY4pm+L4jjsXff
	 Y+vAQuw0NuUiU3AtCjxgfjLygWddD2duRRKtMnyFh1O3RIjdmGR6m1bGQKQXza3NCN
	 l7HUpPUn39X/PAnp2E3B3WZDMfo0UN+t4YHj+k4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko-bot <sashiko-bot@kernel.org>,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	Kent Russell <kent.russell@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 195/359] drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc
Date: Mon, 21 Dec 2026 16:51:35 +0100
Message-ID: <20261221155110.601941796@linuxfoundation.org>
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

From: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>

commit 502c6cf900368d7bc394fc35706d4857c159d482 upstream.

All other callers of kfd_process_device_data_by_id deal with
a possible NULL return value except kfd_profiler_pmc.

Check it after the mutex unlock and return -EINVAL as others
place do.

Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261029152000.22001-1-pierre-eric.pelloux-prayer@amd.com?part=4
Signed-off-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Reviewed-by: Kent Russell <kent.russell@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit edebe6570cbe9270d948d25a23f89356b2634ef4)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3471,8 +3471,10 @@ static inline int kfd_profiler_pmc(struc
 	/* Enable/disable perfcount if requested */
 	mutex_lock(&p->mutex);
 	pdd = kfd_process_device_data_by_id(p, args->gpu_id);
-	dqm = pdd->dev->dqm;
 	mutex_unlock(&p->mutex);
+	if (!pdd)
+		return -EINVAL;
+	dqm = pdd->dev->dqm;
 
 	dqm->ops.set_perfcount(dqm, args->perfcount_enable);
 	return status;


