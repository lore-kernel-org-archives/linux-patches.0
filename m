Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385845;
	b=NMo7zWYr2e5t1GmUb2fpmaG8A+YAwX44YzXV63NIVxkGRNfOl7wdCCe5EAnEsMx/SPOq
	 Xs6VLYilDU9m5Aq+ciwyy4iVe0Lox9S8ZAHIwChUkzd3Att7sKQ63kv1TLwxmen45ya7c
	 4Z2e9HQEHDYd9pnoA+NdzYZ8c4LjRpj2obiKLTXn8liFatr0JuyWUy/j0T8sjRW3WpQ2K
	 vIZUiI1EMPcNlKGiM3CJpIG/rrKJG5n69Qmbz+CsGxsIwjR7ENznoQ21vETpKdqysKeE2
	 LybFafHaA3fWuF9mt06GsIZy8OYF/OiGetPROpCtqQx6rr/TsZbmJbiN4QyZIBb0V4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1KyxpApLvUh8KOGHuU5QUOotxz0OXsMQ0XEH95si4g=;
	b=gWC/rdH6S4rAUyj8ahlSjAyyTmIABcsmIt8wmn3nG45SzbFR6J2q+SZKnpHp1J48rsVv
	 OZyCDhIXyYdJegL5a+bB1Flm3jaOg1VQDqDFR9DxaiQ8d3qBnb0PqZcAp0rEVhYORcFN8
	 wkFg+namS56hG79Vn1fpMX5NL46zQAjCo7FAxjeJDRqjvKSKk4wBm/Jn2LT3Sk2Wjqe3c
	 V4fk2+kz3SEEqkH2MPnSwkeRoBvrbYFBO2bA6BNHXw9vEv1LLzuVqYZAV8jtrWhwH3OLx
	 81tI/q8xkVlAPriIMfB2B/hgUG8TxIJYytiQXpPUWiQhS9ZjpTZX+14sAjhb+qxgspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wi2bJC1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676E5606A322;
	Fri,  4 Dec 2026 12:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wi2bJC1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B2C1F000CE;
	Fri,  4 Dec 2026 12:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385845;
	bh=i1KyxpApLvUh8KOGHuU5QUOotxz0OXsMQ0XEH95si4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wi2bJC1JvN/FvuikQ+M2ni7/vw8iNF2FWPg9VusyecXy4peWWDTm1JZZ2Iy+d+0vI
	 flWnUADREeMKtAIdkX7cG6tq1yzmJc2CnJur85IG4m3Hf++9C12FOe5ZmfkDPkysWC
	 PIW/x+kQ8p6LtWMfizc0GPrqOrUmiGOvMu8oQ0PI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Molnar <mingo@kernel.org>,
	Kyle Huey <me@kylehuey.com>,
	Luo Gengkun <luogengkun@huaweicloud.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0714/1167] perf/bpf: Change the !CONFIG_BPF_SYSCALL stubs to static inlines
Date: Fri,  4 Dec 2026 19:02:21 +0900
Message-ID: <20261204100720.667207479@linuxfoundation.org>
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

From: Ingo Molnar <mingo@kernel.org>

[ Upstream commit 93d3fde7fd19c2e2cde7220e7986f9a75e9c5680 ]

Otherwise the compiler will be unhappy if they go unused,
which they do on allnoconfigs.

Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: Kyle Huey <me@kylehuey.com>
Link: https://lore.kernel.org/r/ZhkE9F4dyfR2dH2D@gmail.com
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d8b4e6e33a36b..dd7397a162f1a 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -9679,21 +9679,21 @@ static void perf_event_free_bpf_handler(struct perf_event *event)
 	bpf_prog_put(prog);
 }
 #else
-static int bpf_overflow_handler(struct perf_event *event,
-				struct perf_sample_data *data,
-				struct pt_regs *regs)
+static inline int bpf_overflow_handler(struct perf_event *event,
+				       struct perf_sample_data *data,
+				       struct pt_regs *regs)
 {
 	return 1;
 }
 
-static int perf_event_set_bpf_handler(struct perf_event *event,
-				      struct bpf_prog *prog,
-				      u64 bpf_cookie)
+static inline int perf_event_set_bpf_handler(struct perf_event *event,
+					     struct bpf_prog *prog,
+					     u64 bpf_cookie)
 {
 	return -EOPNOTSUPP;
 }
 
-static void perf_event_free_bpf_handler(struct perf_event *event)
+static inline void perf_event_free_bpf_handler(struct perf_event *event)
 {
 }
 #endif
-- 
2.53.0



