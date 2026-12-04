Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383013;
	b=4QSpuj9tltgtGOKXe/WeAwOQzNSrcrvH7rHGecJajvS6Xgu5DqqvZ/I8dQ4zGYfQAmoQ
	 tNScnd+2lfOeUj2uypBLo/oymRIQh8xJfHH7VMzvBMimYHO9rcpqbggYNn3T23IK524Xv
	 nCw9Ce6UPhoQpqtea8prwhTfqXbG3II0RaU2FpcaSxQga/RnpdhqFJZIDotTulroxps47
	 K2NsIdWPzCpi6oRrNKJTlFhYFtk7jCrF0EpQ2xX+ch4wYO9V166vMGFUvHlr44mhrJ0J3
	 DQISYS+vEsrglfs2g/tTbNNKmgHj6kvlkhsR5MRbuVgAZOw56h1cv0Vtyi0N9zplicQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fzBKqjKQa3x/2R5027NUaPZUA8213Zzdm9Z9RT5uEG8=;
	b=W+gAmAuADtRDG3jMJUg7tleH+8ZiyuFlL2rY9rM44p2pfthNB8pHmHYFAF+XUWVX4xym
	 Qynkngn7aCGVR0lxtXwqEeAzxfOwuL/v7YG0p+9CKk8AcPxoc19ifpBlOec3c/C7o6brS
	 2bWzRMlRRABKhp8lLv9kYE7JrfcrbltaiQ142aiJrEmMmoDwDjxvuu8sxtS45hf87yFFF
	 I64X4XC/6U6KVJqbFvVgg+8exGai53EXT4Q5GOiqKWrcoMNyoUpsgWnMO68M2RB5svS3S
	 rq7QrwORjoWI9VLVQQ9x1T5ksOs+9ECYP7BMj/eVfctYOR+6OVucVJi03MP6AqgWfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1kWwgn84;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CE9606A32C;
	Fri,  4 Dec 2026 11:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1kWwgn84
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8711F00A06;
	Fri,  4 Dec 2026 11:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383013;
	bh=fzBKqjKQa3x/2R5027NUaPZUA8213Zzdm9Z9RT5uEG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1kWwgn84LexNzWmwGuFQCrRbZpDZW4fyOun5/WvfetouFKmT2pGLj545Tf/FZ1yCS
	 QPIFhKke3Lq/+mHMLJ/jPIBplOPm5SPx31S+6CH4lqbxYrQFHE++1xSJ/2fanTuNoX
	 b5IpbeuzqkCgjdQIEX4LmMeYFO+wMJZ0NhoqXeA8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 690/703] drm/i915/ptl+: Fix TypeC detection for eDP on port B
Date: Fri,  4 Dec 2026 19:09:49 +0900
Message-ID: <20261204100646.194302627@linuxfoundation.org>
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

[ Upstream commit b8c29d1e64a712decce01e3671bf7e6ec6bd70a0 ]

On PTL+ platforms with eDP on TypeC, port B's DDI is connected to a C20
TypeC PHY. Identify PHY B as TypeC and map port B to TC_PORT_1 when eDP
TypeC support is enabled.

Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9196
CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-7-imre.deak@intel.com
(cherry picked from commit 20e3d954f70486bf14000fc1a6dac7c34e6e4f07)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
[ sashal: Adjusted context lines to the tree's older comment layout above intel_phy_is_tc() and shifted offsets, with a prerequisite commit pulled in to split out intel_tc_phy_port_to_tc(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_display.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1837,6 +1837,11 @@ bool intel_phy_is_combo(struct intel_dis
 		return false;
 }
 
+static bool intel_phy_is_edp_on_tc(struct intel_display *display, enum phy phy)
+{
+	return DISPLAY_RUNTIME_INFO(display)->edp_typec_support && phy == PHY_B;
+}
+
 /* Prefer intel_encoder_is_tc() */
 bool intel_phy_is_tc(struct intel_display *display, enum phy phy)
 {
@@ -1847,6 +1852,9 @@ bool intel_phy_is_tc(struct intel_displa
 	if (display->platform.dgfx)
 		return false;
 
+	if (intel_phy_is_edp_on_tc(display, phy))
+		return true;
+
 	if (DISPLAY_VER(display) >= 13)
 		return phy >= PHY_F && phy <= PHY_I;
 	else if (display->platform.tigerlake)
@@ -1893,6 +1901,9 @@ enum phy intel_port_to_phy(struct intel_
  */
 enum tc_port intel_port_to_tc(struct intel_display *display, enum port port)
 {
+	if (intel_phy_is_edp_on_tc(display, intel_port_to_phy(display, port)))
+		return TC_PORT_1;
+
 	if (DISPLAY_VER(display) >= 12)
 		return TC_PORT_1 + port - PORT_TC1;
 	else


