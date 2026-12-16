Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440148;
	b=ie7827VrtZ52nyeryeS/6QSv0n96IXAis3RDj9UJN56usMBKEncRvZNpwbOImngVuVzj
	 F6rewnM5gFgitgkRzzyRsM9MqPBmqLi5HvFTPXU846fmkVwYbd8ESqNRS08UhKUEuM8PW
	 /VBAIjk/BEURGa3Az2BCIgGpLhbFHueXo5rOGSRNFPtVnx/3HTw5KUgyBwrJ2xAHHlb49
	 N7gS/Cn5TMR7YMNZYOR0awF0PHpMsOjbCBg4nLj533SX2dfsfyEksta6ehfIiLhUCi3hg
	 C+0EDvBVEyax/gJHo06h5Oq/9ud5NBIfN9bhDpajNiu053/f1f7sM/aa+SZZObQkegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=moQn6Bm5SNdTAGl2XG09/7u8WA1qvzcb0Tn8MWCiABs=;
	b=M9ElvAgoMRSW4939sfe3SqULjI03tZjrSq32MWjX5ormfOKdYKZLU5cNlNDMhV5NV/hy
	 leiOGq5PIvETQMCR8FnEpOxkr5BlV9uJLN9nTLmTtsUM+GSXdJP8GXUq5AkshB9pXrJ/d
	 ZpAVL8aPHcm6/Pg+zhSm/F0jXZAqo3k9SRYzMy6spOF17mx3fVr8w4AV6e0VWBM+TGZ+k
	 KqszCDnrX2WrNDB3Snc4s5vchvH8ys4mE1X9H+HOdG5qwxX+9tSGpXOqrd/FWLy4hrvz2
	 w7/X3tlIYae5zwl7iFvGjoxR122dpfeo1NrgQlTD8o4WvJdbpk5cklOi0CSCqbvuLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLM8qJSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E4C606A31D;
	Wed, 16 Dec 2026 16:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLM8qJSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0BC1F00936;
	Wed, 16 Dec 2026 16:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440148;
	bh=moQn6Bm5SNdTAGl2XG09/7u8WA1qvzcb0Tn8MWCiABs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aLM8qJSxCNuJl403+hSLc0i82pzY9oosd2kNgunU47mo/RQE452R9wIBgMRB8LS92
	 5f27wULR2pBJF/P1J/P+9eqw3MzPuOv48OgZymDcidszOrqIFDFiuabqFSzKSvuoyn
	 tcQPu1AJgJSCI5VJmtG/ZLTkwqZPOFkAy9gvSlbg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Animesh Manna <animesh.manna@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 922/986] drm/i915/alpm: Track the configured transcoder lifetime
Date: Wed, 16 Dec 2026 15:53:01 +0100
Message-ID: <20261216145351.077380873@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jouni Högander <jouni.hogander@intel.com>

[ Upstream commit e464a6356398a7050c13099eb5d684b9d2fbb318 ]

ALPM disable can access a stale transcoder when ALPM was not configured
for the current modeset, causing unclaimed register accesses during
pipe teardown.

Record the transcoder only when programming ALPM and invalidate it
after disable. Check it under the ALPM lock to avoid register accesses
on repeated or unconfigured disables.

Fixes: 504766382edb ("drm/i915/lobf: Disintegrate alpm_disable from psr_disable")
Cc: Animesh Manna <animesh.manna@intel.com>
Cc: <stable@vger.kernel.org> # v6.16+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Link: https://patch.msgid.link/20261120112446.1562267-1-jouni.hogander@intel.com
(cherry picked from commit 47ae8ebe01676821fe0366188d576696609d26ee)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
[ sashal: Replaced intel_dp->alpm with the existing intel_dp->alpm_parameters member. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_alpm.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -50,6 +50,7 @@ void intel_alpm_init(struct intel_dp *in
 
 	intel_dp->alpm_dpcd = dpcd;
 	mutex_init(&intel_dp->alpm_parameters.lock);
+	intel_dp->alpm_parameters.transcoder = INVALID_TRANSCODER;
 }
 
 static int get_silence_period_symbols(const struct intel_crtc_state *crtc_state)
@@ -363,6 +364,7 @@ static void lnl_alpm_configure(struct in
 	alpm_ctl |= ALPM_CTL_ALPM_ENTRY_CHECK(intel_dp->alpm_parameters.check_entry_lines);
 
 	intel_de_write(display, ALPM_CTL(display, cpu_transcoder), alpm_ctl);
+	intel_dp->alpm_parameters.transcoder = cpu_transcoder;
 	mutex_unlock(&intel_dp->alpm_parameters.lock);
 }
 
@@ -370,7 +372,6 @@ void intel_alpm_configure(struct intel_d
 			  const struct intel_crtc_state *crtc_state)
 {
 	lnl_alpm_configure(intel_dp, crtc_state);
-	intel_dp->alpm_parameters.transcoder = crtc_state->cpu_transcoder;
 }
 
 void intel_alpm_port_configure(struct intel_dp *intel_dp,
@@ -569,17 +570,23 @@ void intel_alpm_lobf_debugfs_add(struct
 void intel_alpm_disable(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
-	enum transcoder cpu_transcoder = intel_dp->alpm_parameters.transcoder;
+	enum transcoder cpu_transcoder;
 
 	if (DISPLAY_VER(display) < 20 || !intel_dp->alpm_dpcd)
 		return;
 
 	mutex_lock(&intel_dp->alpm_parameters.lock);
 
+	cpu_transcoder = intel_dp->alpm_parameters.transcoder;
+	if (cpu_transcoder == INVALID_TRANSCODER)
+		goto unlock;
+
 	intel_de_rmw(display, ALPM_CTL(display, cpu_transcoder),
 		     ALPM_CTL_ALPM_ENABLE | ALPM_CTL_LOBF_ENABLE, 0);
+	intel_dp->alpm_parameters.transcoder = INVALID_TRANSCODER;
 
 	drm_dbg_kms(display->drm, "Disabling ALPM\n");
+unlock:
 	mutex_unlock(&intel_dp->alpm_parameters.lock);
 }
 


