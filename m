Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382170;
	b=z0f2ZweLGA+R1hDCDdlJtWjVTHLtbYeFQYFESfVNZWPBdBIW+J8YQNIWUbgWrI0sSFhZ
	 Gi8kpRtqYr/Eq2w463wT1gJCIDsx6D1YkQuQMDMYyb/MnMO0aFbGoohx6Rg45kbtUEzMT
	 EUZSCkRquwAOA7/L/+iOsj0cm13/NuJDffKDle7h5VHnKcsJDZXFdfH3fRTharNJOrEnH
	 xIhdl89Z3PPQonmksKaPhUHPohV/Ae892tx/1gXbcpua1DU3k/fZZxDYPg0kOZC7oj4zc
	 PtKlfhbsIxzWG5uZP9HlR7TCweXh/VCnS6QzN0SlMVBCSOX6GTherNLM8/EVpXALxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UiINLQilYkYas6Z9i7YM54MW+FxYLwLQzF5W59gxuF8=;
	b=PVckXwXvwZD66AU6mR4Eb7k1Aqbalr0XfqOoyXcbtAHIpDCkp9KQF7KPsepYodGejJOA
	 rwzTwzGNINjPQSfsWZ4nCqJjewLA7wA01CC7ixTWel33qSVW5ho7CTANCJxQVHhUAfy3a
	 /5W3Q+4+t9Sk/+LWKXB6t4f9j5TXE8ptXZUP4aLLpFtQzzMKPGnzYd1aF6Y706DTqHLVS
	 e89NqcsD9hCiMOwwuda2r+5l1U6UbiwS9GLLGdxo5WNYcTXLBA+idZ2E1nrahx/nCSQ5c
	 5kObXZ9DjhiPWvlgxnXNHwz/BWffYBz7yGuueWxOBnUEKMnzIfOqF3S9LpKOiR4RmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3CPTi8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD797606A322;
	Fri,  4 Dec 2026 11:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3CPTi8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3C11F000C2;
	Fri,  4 Dec 2026 11:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382170;
	bh=UiINLQilYkYas6Z9i7YM54MW+FxYLwLQzF5W59gxuF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3CPTi8YNpXPHAPvSpb9/gNZH66WV+GK09ps8Chh6michEaVf9K5IOq+Ye5EfgO8k
	 RHSJt4LLxTI56hyBcjQGdvjKbejGYxhFhZc0v1GeyyTlWsI9KPoJoF3wuyRkP9uZxu
	 ME+INa6NSHXa4QiBYEAwsedt7u8z9aXUjjhst/1s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.18 339/703] drm/i915/dp_aux: Take the TypeC port lock after the PPS lock
Date: Fri,  4 Dec 2026 19:03:58 +0900
Message-ID: <20261204100636.803811821@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Imre Deak <imre.deak@intel.com>

commit 5a3ffd06d47d3a7694288327855d6faff42ec3c0 upstream.

An upcoming change will need to acquire a TypeC port link reference
along with an AUX power domain reference when enabling PPS VDD for the
port during an AUX transfer. Acquiring the link reference requires
holding the TypeC port lock.

To allow the PPS VDD code to take this lock itself, acquire the TypeC
port lock in the AUX transfer function only after locking PPS and
enabling VDD.

CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-2-imre.deak@intel.com
(cherry picked from commit 86fabed8d8cf7db734a9a3f63af5f500cf0ed139)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_dp_aux.c |   39 +++++++++++++---------------
 1 file changed, 19 insertions(+), 20 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_dp_aux.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux.c
@@ -256,22 +256,6 @@ intel_dp_aux_xfer(struct intel_dp *intel
 	for (i = 0; i < ARRAY_SIZE(ch_data); i++)
 		ch_data[i] = intel_dp->aux_ch_data_reg(intel_dp, i);
 
-	intel_digital_port_lock(encoder);
-	/*
-	 * Abort transfers on a disconnected port as required by
-	 * DP 1.4a link CTS 4.2.1.5, also avoiding the long AUX
-	 * timeouts that would otherwise happen.
-	 */
-	if (!intel_dp_is_edp(intel_dp) &&
-	    !intel_digital_port_connected_locked(&dig_port->base)) {
-		ret = -ENXIO;
-		goto out_unlock;
-	}
-
-	aux_domain = intel_aux_power_domain(dig_port);
-
-	aux_wakeref = intel_display_power_get(display, aux_domain);
-
 	/*
 	 * The PPS state needs to be locked for:
 	 * - eDP on all platforms, since AUX transfers on eDP need VDD power
@@ -294,6 +278,21 @@ intel_dp_aux_xfer(struct intel_dp *intel
 	 */
 	vdd = intel_pps_vdd_on_unlocked(intel_dp);
 
+	intel_digital_port_lock(encoder);
+	/*
+	 * Abort transfers on a disconnected port as required by
+	 * DP 1.4a link CTS 4.2.1.5, also avoiding the long AUX
+	 * timeouts that would otherwise happen.
+	 */
+	if (!intel_dp_is_edp(intel_dp) &&
+	    !intel_digital_port_connected_locked(&dig_port->base)) {
+		ret = -ENXIO;
+		goto out_unlock;
+	}
+
+	aux_domain = intel_aux_power_domain(dig_port);
+	aux_wakeref = intel_display_power_get(display, aux_domain);
+
 	/*
 	 * dp aux is extremely sensitive to irq latency, hence request the
 	 * lowest possible wakeup latency and so prevent the cpu from going into
@@ -439,16 +438,16 @@ done:
 out:
 	cpu_latency_qos_update_request(&intel_dp->pm_qos, PM_QOS_DEFAULT_VALUE);
 
+	intel_display_power_put_async(display, aux_domain, aux_wakeref);
+out_unlock:
+	intel_digital_port_unlock(encoder);
+
 	if (vdd)
 		intel_pps_vdd_off_unlocked(intel_dp, false);
 
 	if (pps_wakeref)
 		intel_pps_unlock(intel_dp, pps_wakeref);
 
-	intel_display_power_put_async(display, aux_domain, aux_wakeref);
-out_unlock:
-	intel_digital_port_unlock(encoder);
-
 	return ret;
 }
 


