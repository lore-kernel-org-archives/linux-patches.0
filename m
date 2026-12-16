Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435440;
	b=VthlsBb3u/wT0yKjFkDl3CFUqJgUdyTC4Ir+mr10TtcP2stQ//AhbDge8s/ob8V2MHDD
	 oK1DGApStFi2oIpmY5/jhtsfklP6iT5PoB4GIrM+gZrORJy1/fs7MnSm30/ClXQ5KH1Bg
	 AEpq+CS7YyZnh7yIvxJ+Tc9UpyX5zcxy/31y+TuVUJoqTRuDSGn1cjldmje0nL1zj2WOO
	 8cwsxJag+ooB06YnYFG+Er7S2Rh9Or5gxDn++pWrvx4aUU8UwMUfY88CtTEQnpNzDsvuj
	 TcuSJ+Me4ZTXZA/mhZ49hnsV/3KoAbJvSBTtoaqJWA7VHdlYO50u3fNVjhZ/jhGJang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yYKENU/ZTCiZ/UWaQxdv+1PO4T0fz0VciOL7RMAtcAE=;
	b=Jtn9v1EDrksa3rFrJlzr+yiC6VhTmHOyCbYacKQkDLh5Y+/JE1mtn3XNajNng0vpgda3
	 RiVBoS9JuuBQED+exVR5RmLyii5Nz6ESDs4e27dX+ZcZpy2JKQseBbmdDy0uG2Fz2Ce56
	 a3kky776Zl0QGyLLBB9DqcJmFQVP5HJITxLqD1Sd779H3sJxbZGGYNqvjQ8ctwJbg8fI7
	 vS+PAXPIF+nObkM9q5FesG9iSAa0nkJGiSBOrBuO3hndzEvGKYcvqrdMZxHgf5sSQrEzM
	 BpWE1DVaIu9fBjnhOyG6qJVAxrsFdlPsFDI/6YcVHqZoIB4WRMGYP2oLgsoWYYnjxRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="dN8wh//l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C6F606A31D;
	Wed, 16 Dec 2026 15:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dN8wh//l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58F81F00936;
	Wed, 16 Dec 2026 15:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435440;
	bh=yYKENU/ZTCiZ/UWaQxdv+1PO4T0fz0VciOL7RMAtcAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dN8wh//lBICtftPkZQsRMNOmEgXqzt35SofcyzyTVQ5hv40Yt+J5wXO3JWhw/SfkE
	 NWj92i2pusSA1tRFUxMr63jCsFTgX7FIzsXpOPBVlW1z7v+6c9M4AqytfJgON78CCM
	 fqMQqg9R6fyF2h6iHMl7p5IxFoB7dQDQqemviibY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Animesh Manna <animesh.manna@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 0663/1124] drm/i915/alpm: Track the configured transcoder lifetime
Date: Wed, 16 Dec 2026 15:46:44 +0100
Message-ID: <20261216145359.285916766@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jouni Högander <jouni.hogander@intel.com>

commit e464a6356398a7050c13099eb5d684b9d2fbb318 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_alpm.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -46,6 +46,7 @@ bool intel_alpm_is_alpm_aux_less(struct
 void intel_alpm_init(struct intel_dp *intel_dp)
 {
 	mutex_init(&intel_dp->alpm.lock);
+	intel_dp->alpm.transcoder = INVALID_TRANSCODER;
 }
 
 static int get_silence_period_symbols(const struct intel_crtc_state *crtc_state)
@@ -427,6 +428,7 @@ static void lnl_alpm_configure(struct in
 	alpm_ctl |= ALPM_CTL_ALPM_ENTRY_CHECK(crtc_state->alpm_state.check_entry_lines);
 
 	intel_de_write(display, ALPM_CTL(display, cpu_transcoder), alpm_ctl);
+	intel_dp->alpm.transcoder = cpu_transcoder;
 	mutex_unlock(&intel_dp->alpm.lock);
 }
 
@@ -434,7 +436,6 @@ void intel_alpm_configure(struct intel_d
 			  const struct intel_crtc_state *crtc_state)
 {
 	lnl_alpm_configure(intel_dp, crtc_state);
-	intel_dp->alpm.transcoder = crtc_state->cpu_transcoder;
 }
 
 void intel_alpm_port_configure(struct intel_dp *intel_dp,
@@ -611,17 +612,23 @@ void intel_alpm_lobf_debugfs_add(struct
 void intel_alpm_disable(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
-	enum transcoder cpu_transcoder = intel_dp->alpm.transcoder;
+	enum transcoder cpu_transcoder;
 
 	if (DISPLAY_VER(display) < 20 || !intel_dp->alpm_dpcd)
 		return;
 
 	mutex_lock(&intel_dp->alpm.lock);
 
+	cpu_transcoder = intel_dp->alpm.transcoder;
+	if (cpu_transcoder == INVALID_TRANSCODER)
+		goto unlock;
+
 	intel_de_rmw(display, ALPM_CTL(display, cpu_transcoder),
 		     ALPM_CTL_ALPM_ENABLE | ALPM_CTL_LOBF_ENABLE, 0);
+	intel_dp->alpm.transcoder = INVALID_TRANSCODER;
 
 	drm_dbg_kms(display->drm, "Disabling ALPM\n");
+unlock:
 	mutex_unlock(&intel_dp->alpm.lock);
 }
 


