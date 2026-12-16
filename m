Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444811;
	b=iOysHhCt96GAZ3Bvw84HKYXyY/BRQWUPwo/iQEa6mdtlw9e4MQ/mpW5KVH19GVIaMoVN
	 leRx30/71EuPcgJoIDwaetjSx+uQxkia19g3Z3hgtaZw6S4bY+1LHwbfsKcpheVZtJykC
	 gksOlKqBDyOJDbSVbD/OVrssWRdMyn/F54+80WbrhSzAqV77ZmXGdT8bOggD7xY5YnAyO
	 irmcyg2UlToLySAWmL5yp+UO/XRd9fmnmnKPCgc0ctEsT9NwWhveTnr0wP3yCSe2RhPzf
	 AinMmQJsKsXrITd8d0oR/8+QBc6eNyv9Ux6W8v8EL6nQjSWWVYohXkwKthrFj3Y06aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=59s6jeHVZcrDKHnf2XnFT+mZebUkRJfdAG5tDhymz9s=;
	b=2zWHYo99ujmGqvrEPZpKAETNfgIrfoYBuAnnogbAfgQgBKhyr5LVtZtT0nuYZGBzAY1+
	 i2IhdQmXfiFTOMcLT3uy2t9UUMMB+W6Eg2513zd9ElAfrXtynARMWzQOCU4bxhI1rixO+
	 xzlSzdo+8ZUO3TdK50mwp4/KyyRFq8LUHRL9l1JhS3eY8CuFvPoNXef+ncdre5k6fijP5
	 VwnwyHzDs2sczWz74YDtz5y35tCJlsVwyM6CrBwEjy13VSQwKgYMs+9cZD84gt1rgc5li
	 bbKL4vvdbR67vo/563CM4nTv8Yzhyk1KiN9fvGS7OhWiM7TfVoXHWGklXUyHYulp8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jA1QcVRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C659606A33A;
	Wed, 16 Dec 2026 18:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jA1QcVRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80FAA1F00936;
	Wed, 16 Dec 2026 18:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444811;
	bh=59s6jeHVZcrDKHnf2XnFT+mZebUkRJfdAG5tDhymz9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jA1QcVRdoZliN6+8TI2tk+6XUUZhJDUmtqAf6r3MGRMD2T+Bg58GjaqgmN6aQZouz
	 SoiluVlwpXWOtumz8j6dH6xI3AaCqwN/GhBSFwigHvdDxZOVw9saX4219wxMaqf6p+
	 9ykrtlFLE87KUJ9GDefRWS3MMzdH6QaWpTEPir24=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 238/540] Revert "maple_tree: fix 32 bit mas_next testing"
Date: Wed, 16 Dec 2026 15:48:15 +0100
Message-ID: <20261216145252.840093331@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Liam R. Howlett (Google) <liam@infradead.org>

commit 7a93c71a6714ca1a9c03d70432dac104b0cfb815 upstream.

This reverts commit 4eed29e8a8fd241b3eefd901721db3af7796e74a which is
commit 7a93c71a6714ca1a9c03d70432dac104b0cfb815 upstream.

The test expects mas_next() to stop after the last entry when it runs
off the end of the tree, which is how mas_next() behaves since
ca80f610045d ("maple_tree: try harder to keep active node after
mas_next()").  That change is not in 6.1, where mas_next() still sets
the index to ULONG_MAX, so next_prev_test() has failed since 6.1.43.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
[ sashal: put the upstream commit line first in the message ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/test_maple_tree.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index ab9d4461abc9d..e9f57e0e310ea 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -1872,16 +1872,13 @@ static noinline void __init next_prev_test(struct maple_tree *mt)
 						   725};
 	static const unsigned long level2_32[] = { 1747, 2000, 1750, 1755,
 						   1760, 1765};
-	unsigned long last_index;
 
 	if (MAPLE_32BIT) {
 		nr_entries = 500;
 		level2 = level2_32;
-		last_index = 0x138e;
 	} else {
 		nr_entries = 200;
 		level2 = level2_64;
-		last_index = 0x7d6;
 	}
 
 	for (i = 0; i <= nr_entries; i++)
@@ -1988,7 +1985,7 @@ static noinline void __init next_prev_test(struct maple_tree *mt)
 
 	val = mas_next(&mas, ULONG_MAX);
 	MT_BUG_ON(mt, val != NULL);
-	MT_BUG_ON(mt, mas.index != last_index);
+	MT_BUG_ON(mt, mas.index != ULONG_MAX);
 	MT_BUG_ON(mt, mas.last != ULONG_MAX);
 
 	val = mas_prev(&mas, 0);
-- 
2.53.0



