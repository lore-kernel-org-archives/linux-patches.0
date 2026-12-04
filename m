Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380688;
	b=bRu/najxfI/uvwdEqq3iC7QgCOKhUFY0kyqwBs2r6MR9n0L7XP8ug5F+btmzvoxMdyiT
	 bcbeM96lB8YsO5agYCVMuhQNzGoDcL8v26oACSe/Rwgn3xMLuprd0ixLrx9rXYvAJHPoH
	 x83poKkwJmJL8aWC5qYzoGojwW8r7lKmf7eiJf06h7gVmpoCVs8eXi6QMo9tlWajw01Cr
	 qcDEAFNOobw9l/8DzFK1xFN3BY7/H+FiMtlwEF1S8m/m+j+hk7hNsjQ6krLdQ3Q6NmKKB
	 OnhZNxSGbIvjHBs2/LWWGMKjeeichm7gesHr5Om8M4tMWNNmpv1M2NfJ/lMFMMMoZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RpKXKFdm9t1qgIXGCufxctgOqq5d09oZ88INZ01LEOU=;
	b=cRb1LCnfnIouKAuAbq/yXw5vHMM8u/4yRySYJ+HRLd1CxaD+Se9Fzz1uX1xrUOielFvh
	 xYKiU2EyBt4/zM1ewTjK74Xw5ZJdjC/py4ch23pvVXpaJUKWus27htQhIHxe/ZcX/y61E
	 /3k5SYFLlqjFD0Cx26R56iPdjn7x/gc1cQNZ4K1FV+dzhStiRpGFpPhRhHAr8hUySiKJy
	 6I+l8Xy5WaRchMQs9h1XpIs/LwEIt3fOIb1vZjLLoDpTKecNFXCR4nB8Dp6S9p2vicu3m
	 fcvaxd1wIfYnLqpTMoDOERzWWsuR4HWXKgc1FNYSf7X1DHjWzjSE1JBJeL5qx7c+S4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W1OBeQ8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00179606A322;
	Fri,  4 Dec 2026 10:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W1OBeQ8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4181F00897;
	Fri,  4 Dec 2026 10:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380687;
	bh=RpKXKFdm9t1qgIXGCufxctgOqq5d09oZ88INZ01LEOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W1OBeQ8z3xiAb9I8iaSmOxxSsArPDAgtm4Jqj9MrQJc5D/NfRjk6w7skkgFNNpRxZ
	 NnNh/ntq2EO46U6/h70J0SVynMRBWqhDdLSIDPgBRJPoB2ckAs5bF+RJBIxknLUdVd
	 5D/orUtI/4uMVDlUWdrrwKOUgBv5WD0XICTuQBmY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dillon Varone <dillon.varone@amd.com>,
	Charlene Liu <charlene.liu@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	ChiaHsuan Chung <chiahsuan.chung@amd.com>,
	Allen Pan <Allen.Pan@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>
Subject: [PATCH 7.3 381/742] drm/amd/display: Update DCN42B stutter latency to match DCN42
Date: Fri,  4 Dec 2026 19:04:05 +0900
Message-ID: <20261204100645.206683254@linuxfoundation.org>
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

From: Allen Pan <Allen.Pan@amd.com>

commit 007e7bf5692d93535adf943cd93c0e49b4e20e9d upstream.

[Why]
The DCN42B stutter latencies do not match DCN42, which can lead to
underflow and stutter issues.

[How]
Update the DCN42B LPDDR5/LPCAMM2 stutter latencies to the same
values DCN42 already uses.

Cc: Dillon Varone <dillon.varone@amd.com>
Cc: Charlene Liu <charlene.liu@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Reviewed-by: ChiaHsuan Chung <chiahsuan.chung@amd.com>
Signed-off-by: Allen Pan <Allen.Pan@amd.com>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit c6b576ac64cedc990f3885efa85603fe5998da3f)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h
@@ -191,8 +191,8 @@ static const struct dml2_soc_bb dml2_soc
 		.dram_clk_change_blackout_us = 36,
 		.fclk_change_blackout_us = 0,
 		.g7_ppt_blackout_us = 0,
-		.stutter_enter_plus_exit_latency_us = 14,
-		.stutter_exit_latency_us = 12,
+		.stutter_enter_plus_exit_latency_us = 15.5,
+		.stutter_exit_latency_us = 13.5,
 		.z8_stutter_enter_plus_exit_latency_us = 300,
 		.z8_stutter_exit_latency_us = 200,
 	},


