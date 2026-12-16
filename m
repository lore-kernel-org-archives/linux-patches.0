Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435324;
	b=PoBymCDIKU8kT8Qv0kC+eIA4vWdT6Vj/wmSAwbudTyl3iLQW+7Za5XXNf4E8U46RBp2q
	 P1KTtNh7z4wU/2JcfeLdDahYUjBQMTd1iXspVp/+vri77jYNrx1MI6DvXhst1nu9cjAGK
	 HBuHuZD/U9izTJTXfwSQI71LZtLAqoNniVz4G/MHPnqDX8onIt80fMFssTLIUhIXyeSTh
	 t1HgSRNDEw4MJr6mrII8AfyOVVc/3Xt3Cc5wRMOlyMZwz9a8a83bO1Ua+iOOkw4PzBNNY
	 mnsn9pUaGxZ/J1q0hfm7wCv40D1P1aIzEJFzfCYEym9TV1y4k7k+cZt16jGTm28BrcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=COvPsVjDjm6VCcgekBsFOqKt28Yt1buBqzIApw7JWTA=;
	b=OPvYH1oR0F2VVkmE9zzQCNdNrohXRzdtZAk546dbIwhCZ2I85f3CAQSPf9XBhNqT1xEV
	 /EyRE0xx+Qq0z5HHdIvxZentB5gWPVt5nkA0fubSIWnTBlLGYOlwWjGWrta0Wsn2EW5Ac
	 vQ0E7tfdIAbpRRZ+YmzDhhipyFNqqgzAwPP+YnbFNuas81EJAyZxQSIKGkGhDPhu6P7pu
	 WrhTOLrGDgGWe8PWRFTS7QWkQti5QxgHMipCPRy3a0d7k2+Vg+O91DmjuovfwEaCpS04j
	 mKIEADUROCOCToDVZhqLrAGIEslkhAu7BQMAe4Q5fIDPaYXVaCKhSutJxRyggEYYi0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SO0iWDJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301D2606A31D;
	Wed, 16 Dec 2026 15:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SO0iWDJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A631F00936;
	Wed, 16 Dec 2026 15:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435324;
	bh=COvPsVjDjm6VCcgekBsFOqKt28Yt1buBqzIApw7JWTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SO0iWDJpuOJcoI82XKgMem4RuhQHPjkCEhu0mcoi+SuqMdheiGUK5JbJQXcD5tfcb
	 wMS92GMb2ejY+BygXwlfvLGWS4AvHjEmwN3OO+XUFTiTUMCrIDHNCjLKJ2I/qeZnNl
	 WNA/V/jpLoI0mEp5TBm6K7aT62ym3LMNNiB5K4Ao=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Aric Cyr <aric.cyr@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
	James Lin <pinglei.lin@amd.com>
Subject: [PATCH 7.3 0621/1124] drm/amd/display: Skip DSC padding borrow estimate for zero padding
Date: Wed, 16 Dec 2026 15:46:02 +0100
Message-ID: <20261216145358.184034324@linuxfoundation.org>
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

From: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>

commit a6a501d17fe08b20fd13f097577182400c47bac2 upstream.

[Why]
For non-DSC streams the DSC padding is zero.

This causes the borrow-mode estimate to always borrow instead of
falling back to FRL_BORROW_MODE_NONE.

[How]
Return early in update_borrow_mode_from_dsc_padding() when both
hactive and htotal padding are zero.

Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Aric Cyr <aric.cyr@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 17d6591c4d844456ead2e3c42778c666cf52d784)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -1078,6 +1078,10 @@ static void update_borrow_mode_from_dsc_
 	uint32_t h_blank = timing->h_total - h_active;
 	struct frl_borrow_params *borrow_params = &frl_link_settings->borrow_params;
 
+	if (dsc_padding_params->dsc_hactive_padding == 0 &&
+	    dsc_padding_params->dsc_htotal_padding == 0)
+		return;
+
 	borrow_params->borrow_mode = frl_modify_borrow_mode_for_dsc_padding(timing->pix_clk_100hz,
 		h_active,
 		h_active + dsc_padding_params->dsc_hactive_padding,


