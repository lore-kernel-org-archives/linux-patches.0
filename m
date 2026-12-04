Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380611;
	b=Fb4ini3dL30SoZk3fzzCmu08au23dPQUKkAVcSCI4Gh0YpW6B8efTOQWXvHI5x1mR0wa
	 pimcWDfuvTg6/gGgfJ5Kfbm+M27Y7D/OuRFSOudfk++gNkAQz766esSW7IqHRrI8RK5Ss
	 GTlBl081fMb9l+bdMDz3hdbBV4+00OaHBC63pafhsNWwhzlBEMizWm4rJA5WoQg3WAgbK
	 FYYRww/McrdVyeJWTVkj3FvcHwK6146gzqJ9//ZjXo4OiGM0QUziCb9OwUdCGKwYOXWj7
	 vqQ01ssUT6JMlp3gjbzXTcWYt5SgjBJzCD8klSVBt98dTx5HygKbtpVj9Wk/FEHOZvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m01A7mkBpW2DMbUMWJWEb8VEnxpRMeH1NjgKmGV65vo=;
	b=zlbAJGBJ+nN/NY7jSmf64jhdof79v909+nNUzMBXxY8HpXhUVODD4wHfIhmn98sjk+A9
	 VIdHhmd7Y3W1U6eKDbhsZcKJhw5uwUPulj6ONgG9vG3XqU5AjJ6/Ni7NEI3q1jyzo+sB5
	 ytp5lngEaYCkVVN3jpv0BLx27lDqpI9QwWBecu0xr2B/uvrTpP8uSEH8UH3VDggTHPwM5
	 5ocEZgBPPb9Yg7ajBuykIOjHQ+qya+oyLDNAs9ehzESYzd6iO/JyPkrZOldtqDsepyEiV
	 6/PDJsCIbXfcf+297YUwst0MLjeY4KneWfNzr7ETqrOSrvXLJDRbDR1qbBGtzwxK0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VQAt8Gsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB38B606A681;
	Fri,  4 Dec 2026 10:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VQAt8Gsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB1E1F000CE;
	Fri,  4 Dec 2026 10:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380611;
	bh=m01A7mkBpW2DMbUMWJWEb8VEnxpRMeH1NjgKmGV65vo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQAt8Gsn5ZaKq7RmPhbSXt/2xa1MP8fmIN6bUsSuMX/y1+HHIgCB1+G70I3v0mcHy
	 ePJ90JVfq6uHkB0t+zz3zB017o33ulrgOufVANxw0lXagqSW4AaJPkNtnnA624hMR3
	 TNbM2+MWBGUF1IJ/v2KJTrXx4WrsuhTXW6DVXmXU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 347/742] drm/i915/ptl+: Add TypeC HPD pin selection for port B
Date: Fri,  4 Dec 2026 19:03:31 +0900
Message-ID: <20261204100644.281200182@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Imre Deak <imre.deak@intel.com>

commit 899f7dc007391b8e3fd514b30645cdb263970db3 upstream.

Handle the TypeC PHY on port B case while mapping the port to an HPD
pin. This prepares for an upcoming change that will set port B's PHY
type to TypeC on PTL+ platforms with an eDP panel connected to a TypeC
PHY.

Keep the existing port >= PORT_TC1 case and its HPD pin mapping for
DG2, where PORT_TC1 has a non-TypeC PHY.

CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-5-imre.deak@intel.com
(cherry picked from commit 0f35ced2b44db21527cdb80065e80693fb0ab563)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_ddi.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -5018,6 +5018,8 @@ static enum hpd_pin xelpd_hpd_pin(struct
 		return HPD_PORT_D + port - PORT_D_XELPD;
 	else if (port >= PORT_TC1)
 		return HPD_PORT_TC1 + port - PORT_TC1;
+	else if (intel_phy_is_tc(display, intel_port_to_phy(display, port)))
+		return HPD_PORT_TC1 + intel_port_to_tc(display, port) - TC_PORT_1;
 	else
 		return HPD_PORT_A + port - PORT_A;
 }


