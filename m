Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443549;
	b=tFjxR/eq4BhiVLN9rGdLtLwVE6oS60lAiUQysf4phxXOEQUaYI3kNI1+ElMHFVlPDxZV
	 Sewgzf4jVGs1pzfrkdeJQDZYLNe40Cqvsmq6w5lRxcsnqutdT7gKgUdL4AnSlfHXylLlF
	 vtBXmXHSfLLs3rYxh5pu+UEHp7w06A0fLOZWnuR0bW69r3isB1qMHrSaCeIpDFhIGwzrD
	 cnIYrS7r5dOGgsvz5dUkdWnXwyZy4QbHSTMth8daRaS35Pqp+SCMgNXbVE0nw2d7yufFv
	 xZXRKe7XCBT5xDJTc3/IhK3n/pCfs9EQxybdPlauYiVizTO9CpEA5GlePD8LUv3PhKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jxfLpNkidyQcwn+fZyxGvoP4qrmJtEZIpCC/re+kuqo=;
	b=VSXbARDqhc9UVjdvDVqe7Uk5HemHPXT8cWwjBHX9YWH+AmgEt6Nwxl+PcTv9phBPJmDg
	 CeW2GhnFUt/Pt5hNTUfQL6K3R28j2HJK7JvvozDC+3xxR1w5NNqvb1O9rBZxzDurGZmgq
	 rPoI1Pt3pLamHdo+vbKIOsPomsl8P+fnnMVGXYznzhQo4aasJ31FUKB4JYDbm7gqD1Tse
	 x5qGdAcOhOGeLlSQLFBPD49P7qCgi8ofB4hdrNxENcPurxoXFsLDnTfERHF+jiI1F0KTU
	 0YhiXPqHsXFm5i8XknCDUNESrlTN9GQjUga5QKHJlD3zNVsGKBMQLsWlD1QqIqytiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HydxY7Jq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53468606A32F;
	Wed, 16 Dec 2026 17:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HydxY7Jq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FEEE1F01567;
	Wed, 16 Dec 2026 17:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443549;
	bh=jxfLpNkidyQcwn+fZyxGvoP4qrmJtEZIpCC/re+kuqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HydxY7JqnkOrxNYtSxH9cqk3PqJnwl3mPavDOjzJdTz4KM3SI2TTEiFTlygQmqzo5
	 PJNTtcnCg4PPoOvezXYSRRRFAbaBcW5Thb3xt17M/2qCegqN/SDrq71dXYvp52tW4a
	 CV4rTDaKKZreBLt62zJKhECRFgLwEpWLzyuL9BM0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>,
	George Zhang <george.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 425/631] drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()
Date: Wed, 16 Dec 2026 15:50:01 +0100
Message-ID: <20261216145305.302835677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>

commit ff37a7367d76adb77db543009fd1a39a80ab649b upstream.

resource_find_free_secondary_pipe_legacy() returns NULL when no free
pipe is available, but the result is only passed to ASSERT() (a
WARN_ON_ONCE() that does not stop execution) and then dereferenced in
split_stream_across_pipes() and dcn_bw_calc_rq_dlg_ttu().

The sibling resource callers (dcn10/dcn20/dcn201) already NULL-check
this function's result. Do the same here and skip the split when no
free pipe is available.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 74c49c7ac14f ("drm/amdgpu/display: Add calcs code for DCN")
Signed-off-by: Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>
Reviewed-by: George Zhang <george.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2d6b1c33f0353b8a9112cf2362c6db8972d97838)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c
+++ b/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c
@@ -1260,10 +1260,12 @@ bool dcn_validate_bandwidth(
 						/* pipe not split previously needs split */
 						hsplit_pipe = resource_find_free_secondary_pipe_legacy(&context->res_ctx, pool, pipe);
 						ASSERT(hsplit_pipe);
-						split_stream_across_pipes(&context->res_ctx, pool, pipe, hsplit_pipe);
+						if (hsplit_pipe)
+							split_stream_across_pipes(&context->res_ctx, pool, pipe, hsplit_pipe);
 					}
 
-					dcn_bw_calc_rq_dlg_ttu(dc, v, hsplit_pipe, input_idx);
+					if (hsplit_pipe)
+						dcn_bw_calc_rq_dlg_ttu(dc, v, hsplit_pipe, input_idx);
 				} else if (hsplit_pipe && hsplit_pipe->plane_state == pipe->plane_state) {
 					/* merge previously split pipe */
 					pipe->bottom_pipe = hsplit_pipe->bottom_pipe;


