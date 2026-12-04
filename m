Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385078;
	b=SyUanbvjKBbqQ7vgtbsbvYpIrJ71CmVTd/3ObWjy2EtMJGgYm8ysUtNfiEQlHbXYfq7l
	 LsO9REm1RY3Pi4OTZr6CjjNdHntp5uTI659llY7nPawJqZgC4dQuyhpXSLB8pX9oBEfY4
	 Gsce5//2zW/yR4W+mfqzYHl2PgZgHVlWByI6o/lcE+ED1xPKecvMsXWbhJRFtmVWtwzAl
	 JpL7ySTkhjgtOXpZu874oSwhDPuyQCP3PGVLn8MdcCmuakILdg/bd+Wc1eRtyQRhnI/nZ
	 5HMOgJQrY325d/bHVMPsSELb7YanPqBlkNOYxWmRcICpSFf2DCWckcSPO7SIropITtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oRHiS8hg+3Z927pfJnAV7ERsm/tqqPILYs0eOLHNpvE=;
	b=ZqG8lD/839Iz7XoC9Xjb7mjd5UfBa+jufsr/nT5OjjkjWrkrRYJXw1GHAM4O95DAH//l
	 uZUnUNckSvTVuF9mm1+Dk9FEqwidZcDvFe0ukrJG/7ye8+nkaBj1KPUA84PpUx4YrDuO9
	 ErlOYTQRlHDtMANC/rJLJq51e3tjHbgSrbPoHq7JPGipQL0AAb7ru2w6BZ07i48I7dcPX
	 eXo/8bnoam/yI38cMH2zajeNJ549OKo09uDQrZGSkJkol2GfmSqSH431UsmIpa6CpC8at
	 YJanxlxZxAAO4AsjQY+9JAderkqT+017Ou9ICw64cglw+yEgUdgk93SCfJOoFcfIanA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kzH4v5Ec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E19606A322;
	Fri,  4 Dec 2026 11:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kzH4v5Ec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6D51F000C2;
	Fri,  4 Dec 2026 11:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385078;
	bh=oRHiS8hg+3Z927pfJnAV7ERsm/tqqPILYs0eOLHNpvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kzH4v5EcUDEJGw0cYXFeIw7rYP5qcTs0JLEF1+37H7z/AnX9aaV7RWLdIZxOi6nmp
	 AA+jaoYltimupbPcNWgYWxyrgjyq5O4cLVN6vUi072DNqkGY7gs9VIoVEL8hXAITxG
	 6F6MSkqxSj3tXGfg/4XaqDu7zsMNjHh1YSgo3npA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Remi Bernon <rbernon@codeweavers.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0408/1167] perf symbol: Add missing symsrc__destroy() for libbfd
Date: Fri,  4 Dec 2026 18:57:15 +0900
Message-ID: <20261204100712.651093798@linuxfoundation.org>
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

From: Namhyung Kim <namhyung@kernel.org>

[ Upstream commit 35477b351e6a697c85dc7d37e5081621889f8e40 ]

When libbfd loaded symbols and there's a pending syms_ss, it'd be lost
or overwrite existing symbols.  Let's destroy it before breaking the
loop so that it can safely return from the function.

Closes: https://lore.kernel.org/r/sashiko-outbox-162540@kernel.org
Fixes: eac9a4342e5447ca ("perf symbols: Try reading the symbol table with libbfd")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Ian Rogers <irogers@google.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Cc: Remi Bernon <rbernon@codeweavers.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/util/symbol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 11afce318f89e..bf13da811df2a 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1868,7 +1868,7 @@ int dso__load(struct dso *dso, struct map *map)
 
 		if (bfdrc > 0) {
 			ret = 1;
-			break;
+			goto out_destroy;
 		}
 
 		if (!is_reg || sirc < 0)
@@ -1921,6 +1921,7 @@ int dso__load(struct dso *dso, struct map *map)
 			ret += nr_plt;
 	}
 
+out_destroy:
 	for (; ss_pos > 0; ss_pos--)
 		symsrc__destroy(&ss_[ss_pos - 1]);
 out_free:
-- 
2.53.0



