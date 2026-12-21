Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868911;
	b=xq3uJ9YIR77jocs04NU2LifDTMmLng+qm3xvBowoMPL7tkj5lj3oxzJHVfTwKkRfk/vm
	 pM+0vU+/l1sJTbcgGYh4jQf8gdfAytARD2JJP3YKbou+9TlZqb91pZL4EDctPmDRDdmOF
	 0O8+V9Dm4y3GDwB2/XakMteykQ7XxoXRmEyCEMH8vvZDo3RMn/v02/Mi/XaR56MMNdGlp
	 sWeVcde2uQ7HSmodybASA6hGBP2uq/Bg2U+XGS0zcuePjaT9nA/TBQUWxFHH+bdWVzgBx
	 Ld17ngvT7claCH8aXX4SIb6WHiBAOpswWbD4Z8dC8Dgd++kyGUYp2x2+9ec8VMVRawA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WUeACaLMUzpcnIxLzp0iZtKqDh5uWm3asOwoqI0MHiU=;
	b=tFsFdXmfitiizGjlgd2Y5Zhk5uI9N8VkBv3Eoq+Cz0H5u81Lym8YZZX1kN+fPyDVbxqY
	 VAhhqmbQ4MKplAlLOibjmazbUncK/ABK3kREeHuDDD9QxKaP5YEP88/KwFqdy2TNoCuNh
	 YaqXHlheJrQoD17MpEYPCmhvh4DXtMLrLkcU/kOYesip8VOcJiMvYtChY31gFv6cshKzy
	 JMvCEh1EmmzHNQYRMhLrWHg5lVm56T47A+d/iw3SAd46NETAsHboeIL/W+sC5p98MVt41
	 6EbzPgCsKIQuvoicWKjnjHF8C1se782o9ViZTa+qYD6Uj3eXTNrVzQimE8rrTOUKUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Py4n47Bo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E667606A31A;
	Mon, 21 Dec 2026 16:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Py4n47Bo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B971F000D9;
	Mon, 21 Dec 2026 16:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868911;
	bh=WUeACaLMUzpcnIxLzp0iZtKqDh5uWm3asOwoqI0MHiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Py4n47BonQWpkT8ousJjdKxPG5VMMXFPzNASAfBxlKatn6hC9G/Pl5wAARJ71O6Uh
	 2XF2Tjl2sII5Bb9z42FOfU2NGegJGuiJFXdO5KMJxc/UU85iTgBVV1sV6dt9vOA+BH
	 0QS4e9SJdKOuJhr18GVCDny1mecUkwtDo+N4yj0w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ray Wu <ray.wu@amd.com>,
	Tom Chung <chiahsuan.chung@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 187/359] drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn
Date: Mon, 21 Dec 2026 16:51:27 +0100
Message-ID: <20261221155110.419510119@linuxfoundation.org>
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

From: Tom Chung <chiahsuan.chung@amd.com>

commit 3973e2e772fec362f42615b21cf1b6a208780393 upstream.

[why]
kbps_to_peak_pbn() takes an int, but every caller passes a uint32_t
field of dc_dsc_bw_range. A value above INT_MAX would turn negative and
sign-extend into a huge u64 before the multiplications.

[how]
Take uint32_t, and multiply in one expression. The product is then
bounded by the types (U32_MAX * 1006 * U16_MAX < 2^64), and the result
is unchanged for every value up to INT_MAX.

Found by CodeQL (CERT-C INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1ff105bd7731490bab8ebc73d1d5f400e589f1f9)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -946,12 +946,10 @@ static uint16_t get_fec_overhead_multipl
 	return fec_overhead_multiplier_x1000;
 }
 
-static int kbps_to_peak_pbn(int kbps, uint16_t fec_overhead_multiplier_x1000)
+static int kbps_to_peak_pbn(uint32_t kbps, uint16_t fec_overhead_multiplier_x1000)
 {
-	u64 peak_kbps = kbps;
+	u64 peak_kbps = (u64)kbps * 1006 * fec_overhead_multiplier_x1000;
 
-	peak_kbps *= 1006;
-	peak_kbps *= fec_overhead_multiplier_x1000;
 	peak_kbps = div_u64(peak_kbps, 1000 * 1000);
 	return (int) DIV64_U64_ROUND_UP(peak_kbps * 64, (54 * 8 * 1000));
 }


