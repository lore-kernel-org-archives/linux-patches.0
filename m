Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868954;
	b=be5kEgxsJQKExs8L414PnsV4DgfE34ks38s0xZttIJImk6dwWOGzref1Lm+0IYubYizS
	 qnW8tZ6i0lSiwCzvdZ/S4ae9r0/ibObtqLYsVjS2q3hsvDaHlTpN1hebV8uDcyEqH7GeJ
	 A+uY8bvSFsKIhFvpmbmD9i3MK1ylHiygIGtQlOGYyeD2O6nuTMG1bpVz9sUR2gekWwQri
	 IZgjlmtdlzkQWyzEsU3hNMKESkKmCM+iWYttGFVyWCNZQ/VeDVF2llZFiPEx89/z155fn
	 lzJZz0KW/evsPgfHDpT0fHjCy3DDFlx0NpCFUNlchje9yA1ojKzywFl4nsbN5QV9+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ilViwmvWYSyfR/HlNJ2q6V4O6SDG8xTFwuCm4N57rYY=;
	b=zzu3DOsoirjQaiQytttRl+/L6TY7K6pFBumejaRfqaqdrNRY6TsT6en6FQgfKSGZlfHU
	 QxdnsOKJO3xc83gjKsRGDPPCh9JHBDz/tZGcYaUA1K5aaZ5wAQRp8Atwvt3clXDOF/upM
	 eiVfxqVcAXh2kxDcr5IGwCTwlxo82Hjw8euMr+n1amLni0mYLCAClu12vKd9hVAreeKmd
	 x2+8TuMUYYPxIC0I6F/tsiVxnxS60DlL10cs01RnOKZz/8zrrOYzNdGeW5G90Gn32EiKg
	 n9CWrC6nkQKZdH2pS1S6hUQKiIxEn4g4Puau8tn2KZy2KUkFINT9ItSNDKk1BUYQZ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VSV79TlL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CC8606A31A;
	Mon, 21 Dec 2026 16:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VSV79TlL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4324B1F000D9;
	Mon, 21 Dec 2026 16:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868953;
	bh=ilViwmvWYSyfR/HlNJ2q6V4O6SDG8xTFwuCm4N57rYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VSV79TlLLSsCv7v7DZ9D9v4bc4fln0ajZuf+4gXNENU1yzZSdPi1+G9a6keCGL8Qx
	 1oALT1GMUiSRB+BxwOSPNPlMifdlTkmIS8C9fmPo+UV4dY9C5An2S7G4Cw/U4E9I8I
	 Nb9XkoZGl7qBmKudgEKojLYuGL+ANq5A4OkJkEQg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Benjamin Welton <benjamin.welton@amd.com>,
	Perry Yuan <perry.yuan@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 202/359] drm/amdkfd: Update the perfcount bit on existing GFX12 queues
Date: Mon, 21 Dec 2026 16:51:42 +0100
Message-ID: <20261221155110.759158537@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit b06fb61b8a30539c0f5af03e44ec79441e8936d4 upstream.

GFX12 sets compute_perfcount_enable when creating a compute MQD, but
update_mqd() ignores the perfcount flags for existing queues. Handle
both flags so enabling or disabling profiling updates those MQDs.

Cc:Felix Kuehling <felix.kuehling@amd.com>
Cc:Benjamin Welton <benjamin.welton@amd.com>
Cc:Perry Yuan <perry.yuan@amd.com>
Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")
Reviewed-by: Perry Yuan <perry.yuan@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 23b8ab4ffb242a07560f3da35c063047fb55a7fe)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
@@ -238,6 +238,13 @@ static void update_mqd(struct mqd_manage
 	if (mm->dev->kfd->cwsr_enabled)
 		m->cp_hqd_ctx_save_control = 0;
 
+	if (minfo) {
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
+			m->compute_perfcount_enable = 1;
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
+			m->compute_perfcount_enable = 0;
+	}
+
 	update_cu_mask(mm, mqd, minfo);
 	set_priority(m, q);
 


