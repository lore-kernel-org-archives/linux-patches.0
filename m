Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384613;
	b=1fKWSeDozUTXKkricC17m/7oXqFeZd4YAAqX2Gz/WhRvqhIzME+Jc8ep4jZq5M3X3vxR
	 0GezraKrzqJV4RiISW6NH5TVC3TzJSnX+CI/Rw7kKDIWfq8kx8bQSSl4jFD1W7Hrbv+Nk
	 po76tuvHhz+dP/0WPWladAChuP+B7uQS9lK7Es8T1iPdFNrbMSqQJmt/R2DW6Nj4DbXLh
	 Ep4a2CnCWd2nXkN6GkDQppWr6exWh0qu6YlrJjDWF//xWef3HTD1/lJVs4d/2rLAxLAtC
	 x5sOykBmZP3885BgJKAkyHoEvkCGeiY7AsjH/Bd6JxAIK19Juo4X7pMZ/TVK9C3iqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZGfbFv4t7Jx0TqJtxDlShOSGuSfAtb48tIoc7CTSrlg=;
	b=f/TjgXYsGk42/j1pvpmHJkjDcKDB9LqvLgj8eX4tb/yfzeblK2lYKDXRJHEgEuIwB2U3
	 lbHzD20BWOWq0gkPHItPE4GEJczf3X3nHeAgO2Vl5LQhCbBzmQ7XQMYWZmQao1TFc977Q
	 3StY3Sgb2RM1+NNTKjwGNQTu7sUBpLCHnDxv8uiec8/vnbKn+3dw57YHPTMHg49RixdPT
	 FZWOLAYCmRg+ySwZO3XrCucLPeoy/m0RudJrfTijp51RnarU+QGuPZzza9zUUvxQzLAxx
	 DL01xQWoXY4WE1T3yAp9Rd2IJexTl56Gq5rC7Tmb9qtPXtlGK5cHzCpkNqdPOnbCHDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jrW025NT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BE6606A335;
	Fri,  4 Dec 2026 11:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jrW025NT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0AAC1F000C2;
	Fri,  4 Dec 2026 11:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384613;
	bh=ZGfbFv4t7Jx0TqJtxDlShOSGuSfAtb48tIoc7CTSrlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jrW025NTa6W1Bgw3w6XKmTuExxgkY2kv0w212tvLtwmeahHBg8yO6AXTWAAsBK4+k
	 jjWkGo05VTFrIrUWyN4GLpuQ3ErTSx7dxC/nTPLygP99MJUwlAv3O9E+aW0RN30D/T
	 kv7esz7u7lEjJhDM2jPE3DIHyh061zyvpNb+qbCg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0222/1167] SUNRPC: Balance switch queue length on transport removal
Date: Fri,  4 Dec 2026 18:54:09 +0900
Message-ID: <20261204100707.854099638@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 8acd94f02a960c8936df25a7af9c02c8ea87064d ]

When call_connect_status() moves a task off a transport marked for
removal, it decrements xprt->queuelen but leaves the switch's
xps_queuelen unchanged. The stale count persists after the task
finishes and skews multipath transport selection.

Decrement xps_queuelen alongside xprt->queuelen, matching the normal
transport release path.

Fixes: 6f081693e7b2 ("sunrpc: remove an offlined xprt using sysfs")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/clnt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index e6b7ee48cad15..417037595f6fb 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2243,6 +2243,7 @@ call_connect_status(struct rpc_task *task)
 
 				xprt_release(task);
 				value = atomic_long_dec_return(&xprt->queuelen);
+				atomic_long_dec(&xps->xps_queuelen);
 				if (value == 0)
 					rpc_xprt_switch_remove_xprt(xps, saved,
 								    true);
-- 
2.53.0



