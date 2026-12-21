Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869970;
	b=TkudYpLYeMmWTS7zAnYwg/gLYb2BRzVMutFRa5OL8RrQPE6ahqVvLL+h0q6UdnlrkdMy
	 YEJ7uWkX0xKaeFRM6JhoOcjxGfUHftwU9ljMoMSklSFbdqCdgQyaFlKnfJFVirMRpTz7s
	 zlTViW3X0zBqV3/5pB6f5bfIYObpPJKdVU4ZNB/tWc3PEO3QxuHzOIeol2a8/MbmCIHuu
	 5wgxJFMCBmhGUsUUNnSeQsMEwswzNhsg609nDCi+U29bSA8HLeGEz8gqPAMZ7xFJycZav
	 nwnNm6cPuwkWeS5ap5ooRsItPOZfOMQM6WUhUWZSY4M6X03OjufNXsZrdNb5oc06vjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=39vEjcoTMiLZedxmVTKtHK7aNFYbOA7iM2Gu+D9zxwY=;
	b=bOZ2NnKOM9h3C9Aiup48iSA3UHdd9ZtDJDQnOihoVe0+zBGmi3NXIuXLAoekIXOhf+/5
	 M++qMThYSRi2kPTNjm3XI9GHIcD4MObMSOzk1Rv6UeTsKmaSk7dUrGMCC3/2aV086lAHa
	 RTZYKLO+1KiW5/LxxuVXzVM6Mwhnz4nc42uCviPF3ViNnrMKtW3z2UA2bjMT9qrNvHv7Z
	 F9nug1iC8dW+UWYeyoYIDL3M6IuxUkZ14KfQ8txUK6O0orpw+4stmcy1qCSEbqd7IUaAe
	 kuA8W4mZ/mUdphjTBZlOGAxtBIKCSRLOaw8hNMMrlkC8c/bNWhXvZMSG0UAsQqzEHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NxO6mMNz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C5E606A31A;
	Mon, 21 Dec 2026 16:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NxO6mMNz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0A71F000D9;
	Mon, 21 Dec 2026 16:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869969;
	bh=39vEjcoTMiLZedxmVTKtHK7aNFYbOA7iM2Gu+D9zxwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NxO6mMNzbjFgB548ouxjBLvq5qY5WG2QoTyXcFqRwXx9vZTY28KzT6jhWSK/wc3ys
	 X13k3pLCkegDw9O5PiwIMfYI1e7VB+jFVFrYx7q7E6gCdR4KHCqMf9cOWqiSglDA7B
	 wo+6AsH8cSqmVELKeY506z6wvOEG1H79D/Xgy/Bg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thaumy Cheng <thaumy.love@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 249/336] perf/core: Preserve the hardware index field for missing branch stacks
Date: Mon, 21 Dec 2026 16:53:10 +0100
Message-ID: <20261221155109.159504444@linuxfoundation.org>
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

From: Thaumy Cheng <thaumy.love@gmail.com>

[ Upstream commit 1220be88f8ec5a78ecc7367bbee4be82b76fa066 ]

PERF_SAMPLE_BRANCH_HW_INDEX selects a branch-stack layout containing a
hardware index after nr, including when nr is zero. The generic fallback
for a missing branch stack currently emits only nr, unlike the non-NULL
stack path and the layout expected by perf's sample parser.

Emit an unknown hardware index (-1ULL) when the field is requested and
account for it when preparing the sample. Events without HW_INDEX and
samples with a supplied branch stack retain their existing layout.

This makes the fallback consistent with the ABI; no reproducer for reaching
this fallback with HW_INDEX enabled is claimed here.

Fixes: bbfd5e4fab63 ("perf/core: Add new branch sample type for HW index of raw branch records")
Signed-off-by: Thaumy Cheng <thaumy.love@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261214030749.1724864-1-thaumy.love@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index c0d2b2c76927f..6412921cca6d1 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8432,11 +8432,16 @@ void perf_output_sample(struct perf_output_handle *handle,
 				perf_output_copy(handle, data->br_stack_cntr, size);
 			}
 		} else {
+			u64 nr = 0;
+			u64 hw_idx = -1ULL;
+
 			/*
 			 * we always store at least the value of nr
 			 */
-			u64 nr = 0;
 			perf_output_put(handle, nr);
+
+			if (branch_sample_hw_index(event))
+				perf_output_put(handle, hw_idx);
 		}
 	}
 
@@ -8760,6 +8765,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
+		if (branch_sample_hw_index(event))
+			data->dyn_size += sizeof(u64);
 		data->sample_flags |= PERF_SAMPLE_BRANCH_STACK;
 	}
 
-- 
2.53.0



