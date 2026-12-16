Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435327;
	b=PTePYsd75hoIC84Q1YSFhwtNgx5Sh2tYJxxmHH/DGpjhu//XyCrDzqBjW5h2kmhLwPqO
	 A6C7g+FWBqX1zcVh2QyXlU/C3z/Qpc2LFl5NLj0obQniLmCascCV5zca3ZGb8X7GXPWrQ
	 2K6WadHUyKZR4CZihJAiURmWKbFE5dFoI3iItS9Ayx1/8NbvNw0OyXoJq8E4J4V5NkJz/
	 E31A6zC6edkczZ/75R/+KoD6nLLwMy+2yiANEQgVLoi6cQO+RuWtEH1eNlfRcQ+3xsqRC
	 CkfzrIbg2GSu9xRP0rb46uXjvI7tmXxTA7uXKjAjc9uG5o4hqO1gQhZVtvFp1PltPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ign7VnhWkPKR04ni4XSHzu6uEtxY7P90QOWXuCTOaQ=;
	b=TTF0ZTS31rG9RuA+43Ddx7fM/VuyJRFGnKbjjOcOf8RAIC/Yr78/rJiGUQcxpHSWH2Mp
	 ZyRUvxPdisbTqKOjdEICMjy87iH2VUBZxmEbdsnbKDftw36PRWbTrHHaVyljQEia4PZMl
	 QoBZRR0gYvahfgcVA+TOlh0hB+xwlYZUF7S5fGnOuIM2pDMNxhOWWP+aqm7NPLdHxg53k
	 7OcSMBbAyRVdgXHA+0rtYpFprjrK/Y2PrLb7FR5xpbZ7u0d3ALQyWONak2bpoiKS2ImlZ
	 j0zIn+IXJWyl+pmxoXBVMOU/POXuLqB7chZRsxa9Gopml82E/MKEawdF2xDuZVaow/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LiuGYpx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0DD606A31D;
	Wed, 16 Dec 2026 15:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LiuGYpx5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BBE01F00936;
	Wed, 16 Dec 2026 15:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435326;
	bh=4ign7VnhWkPKR04ni4XSHzu6uEtxY7P90QOWXuCTOaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LiuGYpx5iB6mtRBvryZk20oDJNyZ23MF08tKUl+lIELX/lcgH7NSVNzXl0/AfoOLG
	 uYIH7cAh+aVXyjQ/wN5X+2bxA4L4jFQbK9Qo85EJcrfZmDDutYx+6E4/bCrlRzJmvZ
	 USgcZviBTs1NcN6AbYZLhnLwr5649X3G4AzMdxZ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>,
	George Zhang <george.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0622/1124] drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()
Date: Wed, 16 Dec 2026 15:46:03 +0100
Message-ID: <20261216145358.209253287@linuxfoundation.org>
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
@@ -1264,10 +1264,12 @@ bool dcn_validate_bandwidth(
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


