Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869810;
	b=PcwuiIAPZlJOa7vvNF2g5kz2X/ggJLRVbaGg08Wyro2GWJAkC2xSn6ory6tua0zPTwRU
	 9i48bC3BbE8e7WVnGEi/iqnd46nCBd3EgEJi8VTlxFlUxdcerQvQt8ukMEdtY4GhqVQLT
	 C7UJ8geBiNLCOY5JnFj1WXdncUHSD3+z0Fs/pbt5jrNtovgS1u1d09xkGlKQZP2bAnXM5
	 pc7ZCcFl9Xbk3jlW6Og4/ZDxONYTCdC19KK6LV8/ngBSbJTvVKn+gg0a1zIXKBFHdFqSf
	 E2yt2SRolKE5IxlTcoRIy7iOYJSFRW9pMUkt80hicsVj3Ni/BaHkjRgU2Y13lBM5Z6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HyKOc6e4+Fq3ebo7jnl3ks5BhXHzBk01IeKVs9g0u00=;
	b=PCl0oMA8X+w+ZmgTqZ4MUpkVRJqDV9KjDN54CImPophAmmKesiAi59OrfyEeMGlu0YNL
	 /V7cU9gc7eTit20vgCA1YsaGQ0Bz4+zq+VW3bZnkfRtmeK0dpMaczjC0Ll2eprZ9WUMIi
	 N1FPjtbABrmzLZz2aGp4wyTOuER0Tdk+bC5ZBzBmn5b3KkuGvHiOabudfhShh3+1ZFLN6
	 0oxqJoJ62CuzhKKaywRudAIbc+DkafzchmcPH0oHUNDGVqz4T5imY4C9rL9Aci62SdWs6
	 RRtJ/ObjEHBA8c4mC+/1yd1qORdagG0LKmEdsTvCyQLksKfTlDTjnCyg+x/UjfU8Cqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LwGY9W7e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D53606A31A;
	Mon, 21 Dec 2026 16:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LwGY9W7e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F4C1F000D9;
	Mon, 21 Dec 2026 16:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869810;
	bh=HyKOc6e4+Fq3ebo7jnl3ks5BhXHzBk01IeKVs9g0u00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LwGY9W7eng+YDDYQFq+8b/JtcloFN1050m7c7h+FeTiKtQhozMU9pUA88NUReNI3X
	 NMTGVGNAi2rIbNMXyi3PKjALJz+4mSeWhA30Aiq5OmQFDXyNYXDnGhSX0/8ZVTxvRv
	 1MCe9DTfIOetKUwxGOgKeHKK8xLaSSKk9HkxMujQ=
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
Subject: [PATCH 6.18 186/336] drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn
Date: Mon, 21 Dec 2026 16:52:07 +0100
Message-ID: <20261221155107.659404437@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -896,12 +896,10 @@ static uint16_t get_fec_overhead_multipl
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


