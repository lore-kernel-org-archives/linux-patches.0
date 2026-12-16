Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435346;
	b=ZvrOI0KiKe+ZoPt9XG9XcejJlfNhkKEN4yYgZxPoKI3ayll35V765pSeS+IL8/Lp3Pcw
	 qdLKq8K92TaoagPORLUiX5XeLAjakCgq1iroT6VMHrdkoTRaw8HcO14OJSSDRuaCEzJGw
	 L+6a/2Cl9kJkQY/zQ0SuVKI5610XqVsqIg5UvgWc+qNuNQXEQyfiR6ZeBG3BKKuSZ1P5k
	 HNEjYzgZu7HJpRVtNytwYyCWFPT43gFvNwY5juwy39BYIrzijBQZMtJ7yru/cEQZIOYNq
	 r38fh7DBx7u6jRQtJRQlqPvQ0uvpzuZYnznZPgnZuwUpLMfVckumcEcprC/RQzPiiRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1yoAX4pX2/tLVFURU4ph8MEu0JxI39sm42Jb3mjXdjI=;
	b=BwrPBQ14Um0C5fLseTsa6IPXpjAHN9/kaFr3Pax5iTVOXAU1eRafPRAC7JPvZE2PznYs
	 aisA+ZPe3stA086rLsTMpKkca78V7otwisDHF2Xcw/epQlnuURth2zu8IGDdetuJ9411T
	 R9Sh6b/p1JpDqo8F9ofK4COFO6MAYtRczm0awiitoPXnqSdZ0LDnWfrSC09yVDEoRB/y3
	 Qm6lAmdADHodmp0kKkYK+iBQO1PcbouruiefSk31IMwnYZKiYCOXtdD0xXE0XEt/swbJ2
	 t+i9jkcf2Tig8dmu/m/lyoPBlFQnVE3dtH2xvfYlPv46V4bRglhmQiey/MhGQCaZX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2o8Sr5qe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E0C606A31D;
	Wed, 16 Dec 2026 15:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2o8Sr5qe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B021F00936;
	Wed, 16 Dec 2026 15:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435346;
	bh=1yoAX4pX2/tLVFURU4ph8MEu0JxI39sm42Jb3mjXdjI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2o8Sr5qeUQCnwthzaYTxSQJ06GAN3b/NR+Hk1dy0CxYAE9if8bHIgXfnkP/lPQoFe
	 XcR3aYJpsFJQkrwpKpmvdL4JN7nTaFEBHcw806rregVs15hmLFflJNASxV0USPI4dq
	 3V+5Bl5sJgU9yV/VstVFqD4+U9a5nXSHpqIkNb+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Ivan Aslamov <ivan.aslamov@gmail.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 0668/1124] drm/i915/dsc: Fix the helper range_bpg_offset()
Date: Wed, 16 Dec 2026 15:46:49 +0100
Message-ID: <20261216145359.423626601@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

commit c84770eb363544f58caba7350e5790134c5cff1e upstream.

The helper used to compute range_bpg_offset() uses an incorrect divisor,
causing the interpolation to occur in the reverse direction. This can
result in incorrect DSC parameters and visual corruption on some panels.

Correct the divisor used by the helper.

Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9247
Fixes: 3abe2824e1af ("drm/i915/dsc: Use helper to calculate range_bpg_offset")
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Krzysztof Karas <krzysztof.karas@intel.com>
Cc: <stable@vger.kernel.org> # v6.15+
Suggested-by: Ivan Aslamov <ivan.aslamov@gmail.com>
Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>
Link: https://patch.msgid.link/20261114070114.3308451-1-ankit.k.nautiyal@intel.com
(cherry picked from commit 12b7a4c7d991071a086ec5ae2ec019ab9459b2d9)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_vdsc.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/i915/display/intel_vdsc.c
+++ b/drivers/gpu/drm/i915/display/intel_vdsc.c
@@ -122,7 +122,7 @@ static int
 get_range_bpg_offset(int bpp_low, int offset_low, int bpp_high, int offset_high, int bpp)
 {
 	return offset_low + DIV_ROUND_UP((offset_high - offset_low) * (bpp - bpp_low),
-					 (bpp_low - bpp_high));
+					 (bpp_high - bpp_low));
 }
 
 /*


