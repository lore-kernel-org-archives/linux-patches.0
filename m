Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869171;
	b=eE07H3F70pbdtWVPvWFZiv1tCOp31SM4LLIqb/Hu+k+1cslrDeRCztKDZigr2jSEfR2T
	 roPFcxB3B2v9FYEqUi46khILtrU49Qe9cTXG0pRrm22lXvHoEtjHvRm2YyVXTb2MWjpJC
	 og+fX9aSuX2a1m28TPMbh1lRZIV//hE2maJxo9JZW09xZUtQfhxjCMmmTR41ocZWojfH6
	 Rds2zaiF/937VxdnDkKrD0QlaZQv2PQ0lZpHKqXVyEgpFm6QYzQY0BFPWf1S1oyXpOrYO
	 qbWKFeS8O2DoL3YpLMNJEt/a+qr9M5uW7f2PplALfuNWgMeznp0fBk/pruLNlGA7dCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWxbswWiRrs2J9/HYpuaYjvmGrNeWknPuthYFgCZnzk=;
	b=WLHrB+0utwKvPP5l9yAM6nJtvxBrpCKBXvEl901pWLKFDkddLfCzmj6xxaF1v2Jik/3l
	 vjKjtBW63+27n6MsoLWF0ZpwmHLCL9nBV+JuvHwk67t0/cmZF+1P93gENX0bpaHSUOrtb
	 IdSwXowxpuPIpWpnHIMEKMVMmJy8Gf0jumPJ/w0nqUOEgW7wIBm0WQjN7PU3JGitQn4d5
	 vEkOuD4e4VEGRzk3FSevb29S+LoKTIQ8BfOwias9pdXiqrtothxNaLlObGUU5s2b1kNmb
	 dB2KHlZjknnlFd16HHqK8avddtjRfzeBopU5ViOt2v3VOyWhrV1LucBX1z5hh4Q+Klg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E0+PcIbc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463AD606A31A;
	Mon, 21 Dec 2026 16:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E0+PcIbc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B9A1F000D9;
	Mon, 21 Dec 2026 16:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869171;
	bh=XWxbswWiRrs2J9/HYpuaYjvmGrNeWknPuthYFgCZnzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E0+PcIbcKtHMZM/5puwESgIRAlxMGwVqux+5B+X1WahXGK04Xc3CWEFocwvgVZgLO
	 CFnJGX/REMw1mXMCesx41eCmK0c0gCS335fFYDinGVSp0+Kotvtf3CFOhUFMjqytHP
	 o9xg5s2fuivImXZU9sSbJI7co9eaYhBn+kxAJR1Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qing Wang <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 290/359] perf/core: Fix missing namespace and cgroup sideband records
Date: Mon, 21 Dec 2026 16:53:10 +0100
Message-ID: <20261221155112.781585800@linuxfoundation.org>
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

From: Qing Wang <wangqing7171@gmail.com>

[ Upstream commit cc05e85ba2dd931b20c2b30ed3246e4bcc49fb29 ]

When a per-CPU event opened with pid = -1 and cpu >= 0 requests only
namespace or cgroup records but never added to the per-CPU sideband
list. It therefore misses those records.

Fix it by adding attr.namespaces and attr.cgroup to is_sb_event().

Fixes: e422267322cd ("perf: Add PERF_RECORD_NAMESPACES to include namespaces related info")
Fixes: 96aaab686505 ("perf/core: Add PERF_RECORD_CGROUP event")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261214125223.3150-1-wangqing7171@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ec3453d380f18..33d3b8f8bacd9 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5397,7 +5397,8 @@ static bool is_sb_event(struct perf_event *event)
 	    attr->comm || attr->comm_exec ||
 	    attr->task || attr->ksymbol ||
 	    attr->context_switch || attr->text_poke ||
-	    attr->bpf_event || attr->defer_output)
+	    attr->bpf_event || attr->defer_output ||
+	    attr->namespaces || attr->cgroup)
 		return true;
 
 	return false;
-- 
2.53.0



