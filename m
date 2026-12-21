Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869365;
	b=e5f6Sgbo6fV47GFDML7HEhfdSRx6ai80do4Mbo+eCgu5S0pnTfV792jiB1IU++djf8VL
	 i2wSsuFhzhqGQvN+QpkTvTX8/1C8TcYzOWXDrFBM3aIkzKGz56XiumVOmxX8FGrQUTAOc
	 sOnMAlJxqNyE7aWX6IqrYohzKe+5S9BPdMJheDr6+lHzLZGMZzgd43GF69YeCE6jN8hQU
	 onBXNUH/zq7PacnXjpQgOMXYf32aYhoh7170rd+YOV5ITUImSR+AHO1mu5NAPNIHxKboV
	 QExUbMoCX7U+MeFOhwvw722UApnUxKx2CnCUv6aMLakqjvPZixJdxtwhLaJNhVlyANQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dRV5+tV79OpmexcZOaZvrjimErEX+tWmX8mL49T7kUA=;
	b=gxx6jqni4zo0LV4yhFsdsUcockSKkDd02QBPJf9WzpQkOpiPjAa4DAsIoxGvav7OLvbq
	 1NRfYITTh+OP+7pKaO/lZ+0geLtsDOTZ66LP8Jm9hlA4D1OxNY9y5cDNUdWEX0OEjrywF
	 JzQ3rEFV0gtWD4ZGFHkvxJkAbOyPEx2VjKyq69Lh/CNW4fzw67/I/QJFxMMCeHU3J+9Mm
	 S6YlnDAlHjZPOufax7Yi3fBdz5KgQUXcUfuHo9bACCfyKnq/TP10UFnyT5Uq9UFe0bNuu
	 goAZhS8I9E1Eto2gg38mFcmQQa7h9Lna1XYapUJh7TOedaPn4zeHM+2gZq8oIrEOpdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lB/ILLvV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C5A606A31A;
	Mon, 21 Dec 2026 16:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lB/ILLvV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94071F000D9;
	Mon, 21 Dec 2026 16:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869365;
	bh=dRV5+tV79OpmexcZOaZvrjimErEX+tWmX8mL49T7kUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lB/ILLvVDYaiItlcCp5kx0lMhsh/Uabz5yXIbWN+8C0h59nGM571pM+yNiDT0kkHu
	 a2CgyZ3B+eCeC7yQqFKmVQg5IhQx3Msl+y7AYo0pk19j+SVJY2NXxu1I0taXwsxxyD
	 rGeFXVaR0Y+jKtG/F77XKOCStF+hzcQVn1D+xoPM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Alexandre Marquet <tb@a-marquet.fr>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 314/359] drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks
Date: Mon, 21 Dec 2026 16:53:34 +0100
Message-ID: <20261221155113.327426649@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit da9b42f6ff546bef4e49f757b3c48ecc78908baa ]

The FIMD -> DP video (pipe) clock is switched from the analogix_dp
runtime PM callbacks through plat_data->power_on()/power_off(). This
only works if the DP device runtime suspends while the encoder is still
attached to the CRTC, i.e. synchronously from the bridge disable path,
and runtime resumes from the bridge enable path. Otherwise power_off()
bails out with -EPERM because encoder->crtc is already NULL, the FIMD
driver keeps its cached dp_clk_enabled state set, and after FIMD loses
power during system suspend the clock is never enabled again. Enabling
the bridge on resume then fails on Exynos5250 Snow:

  exynos-dp 145b0000.dp-controller: Timeout of slave video streamclk ok
  exynos-dp 145b0000.dp-controller: unable to config video
  [drm:analogix_dp_bridge_atomic_enable [analogix_dp]] *ERROR* dp commit error, ret = -110
  exynos-dp 145b0000.dp-controller: failed to set bridge, retry: 0
  ...
  exynos-dp 145b0000.dp-controller: too many times retry set bridge, give it up

This happens whenever the DP device stays runtime active across the
display disable, for example when runtime PM is blocked by writing "on"
to its power/control sysfs attribute. Since commit f2b556e3dad6 ("PM:
runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
it also happens by default, because pm_runtime_put_sync() in the bridge
disable path now only schedules an autosuspend after the 100ms delay and
the device is runtime suspended only later by
pm_runtime_force_suspend().

Tie the pipe clock to the display state instead of the DP device power
state: enable it from the encoder .enable callback and disable it from
the encoder .disable callback. The atomic helpers call them after the
CRTC is enabled and before the bridge enable, and after the bridge
disable and before the CRTC disable, so the FIMD is active, the clock
is running when the analogix DP configures the video input, and
encoder->crtc is valid in both cases. This also matches the other Exynos
DRM drivers, which switch the pipe clock from their enable/disable
callbacks.

Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to bridge directory")
Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY power handling into runtime PM")
Closes: https://lore.kernel.org/all/av9AkwQDhB7O4wgl@google.com/
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Tested-by: Alexandre Marquet <tb@a-marquet.fr>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/exynos/exynos_dp.c | 41 +++++++-----------------------
 1 file changed, 9 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/exynos_dp.c
index e1c9e2946b8ac..aae19cc992873 100644
--- a/drivers/gpu/drm/exynos/exynos_dp.c
+++ b/drivers/gpu/drm/exynos/exynos_dp.c
@@ -33,8 +33,6 @@
 
 #include "exynos_drm_crtc.h"
 
-#define to_dp(nm)	container_of(nm, struct exynos_dp_device, nm)
-
 struct exynos_dp_device {
 	struct drm_encoder         encoder;
 	struct drm_device          *drm_dev;
@@ -44,39 +42,20 @@ struct exynos_dp_device {
 	struct analogix_dp_plat_data plat_data;
 };
 
-static int exynos_dp_crtc_clock_enable(struct analogix_dp_plat_data *plat_data,
-				bool enable)
-{
-	struct exynos_dp_device *dp = to_dp(plat_data);
-	struct drm_encoder *encoder = &dp->encoder;
-
-	if (!encoder->crtc)
-		return -EPERM;
-
-	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
-
-	return 0;
-}
-
-static int exynos_dp_poweron(struct analogix_dp_plat_data *plat_data)
-{
-	return exynos_dp_crtc_clock_enable(plat_data, true);
-}
-
-static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
-{
-	return exynos_dp_crtc_clock_enable(plat_data, false);
-}
-
 static void exynos_dp_mode_set(struct drm_encoder *encoder,
 			       struct drm_display_mode *mode,
 			       struct drm_display_mode *adjusted_mode)
 {
 }
 
-static void exynos_dp_nop(struct drm_encoder *encoder)
+static void exynos_dp_enable(struct drm_encoder *encoder)
+{
+	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), true);
+}
+
+static void exynos_dp_disable(struct drm_encoder *encoder)
 {
-	/* do nothing */
+	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), false);
 }
 
 static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
@@ -85,8 +64,8 @@ static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
 
 static const struct drm_encoder_helper_funcs exynos_dp_encoder_helper_funcs = {
 	.mode_set = exynos_dp_mode_set,
-	.enable = exynos_dp_nop,
-	.disable = exynos_dp_nop,
+	.enable = exynos_dp_enable,
+	.disable = exynos_dp_disable,
 };
 
 static int exynos_dp_bind(struct device *dev, struct device *master, void *data)
@@ -185,8 +164,6 @@ static int exynos_dp_probe(struct platform_device *pdev)
 
 	/* The remote port can be either a panel or a bridge */
 	dp->plat_data.dev_type = EXYNOS_DP;
-	dp->plat_data.power_on = exynos_dp_poweron;
-	dp->plat_data.power_off = exynos_dp_poweroff;
 	dp->plat_data.ops = &exynos_dp_ops;
 
 out:
-- 
2.53.0



