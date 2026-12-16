Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440896;
	b=AEGVfO1Rmab1JdjCrd+1nV6mg6loEJblr5AlPePTB9cD61GBIzDj+ZVg0McC3zQyUXx8
	 PdqbnZaKcDpx3ommPL3gyRdYWwXiOn01kHa061qnshu9FB9n6fZ8gVWxXoG8GWZWP+eFI
	 xE+OUVAIqGfn6KJraRS1ASGmoxGRR4NWZ4v1kiF6gp2uEQtdLLBap2cBNpgRgQa1zsy6y
	 9XlCvf29YGytbGyQ0JuX4EAlPqsEyqilx7aZ4kAH3KQ8XUZRqwjiqhwrK/i9sv/b31I0+
	 9BIsSogLXWa/u9J9jtbSbDkOTsN0BhLrysP5f01XYzYPFI93fn/jNv+wjNrQq/BD2cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0BucNqs4DM7wxK2jDBY7jEVfN3Zbg2NoUbpNZPIbF2w=;
	b=VMxUl5KbHRqLjxNYD70AzwTORc7Ved4dILs9nLnSlBj+uOyrhbY25A/7MxU9y9mRWrJa
	 9GT1EXu4xsCsxWslXxXR1Qt906QUKvX01ZeBj0HepzC69AluNz342Q48pUdMr6eU4jkh+
	 JsURV7vwr4DOEOg14b4cLB6QOSKhr99ROM15hRLAGSgf6rvlamp4btxuIPZ4V9YK/g2uJ
	 WgQlzRcNF4lCI6kF937NQtcJF7YEbOwAjmG+6V0yljaDCNcvdI2VnCFErieVhzuuHhkVQ
	 oNcmNW/w6ISN5yzqxLKjH7ShlYkVVr6qU3/P5Od6G8kXqiu0fzralQ6IWyKl+dFn0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ARixuYtL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AD2606A322;
	Wed, 16 Dec 2026 17:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ARixuYtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1591F01565;
	Wed, 16 Dec 2026 17:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440895;
	bh=0BucNqs4DM7wxK2jDBY7jEVfN3Zbg2NoUbpNZPIbF2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ARixuYtLi9VMVP0NZXETK55L3IUvG53M19Tnjld3AZuKO83jXIrnruvdo+gPaLkTG
	 wfbuessFsPckcJ4xsldUk8gbY2zjSIwIM4QMp1qfiI0WVGGJE/ot3T26eQeLoZLLUw
	 qGnNo8qBoR1gm7qFzqfFIi8SKSV+qfqfWDzJKBRY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adrian Hunter <adrian.hunter@intel.com>,
	Li RongQing <lirongqing@baidu.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 232/747] perf intel-pt: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:45:02 +0100
Message-ID: <20261216145312.095041470@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit a583680672ad8a3c010cfed0218042db0ffe336d ]

Growing snapshot_refs allocates a new array and copies the old entries,
then overwrites the only pointer to the old array. Snapshot recording
with more than sixteen AUX mappings leaks that allocation on expansion.

Free the old array after copying its entries. The reference buffers are
still owned by the entries copied into the replacement array.

Fixes: 90e457f7be087005 ("perf tools: Add Intel PT support")
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: James Clark <james.clark@linaro.org>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/arch/x86/util/intel-pt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/arch/x86/util/intel-pt.c b/tools/perf/arch/x86/util/intel-pt.c
index ea510a7486b14..e52caea4562b4 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -935,6 +935,7 @@ static int intel_pt_alloc_snapshot_refs(struct intel_pt_recording *ptr, int idx)
 
 	memcpy(refs, ptr->snapshot_refs, cnt * sz);
 
+	free(ptr->snapshot_refs);
 	ptr->snapshot_refs = refs;
 	ptr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



