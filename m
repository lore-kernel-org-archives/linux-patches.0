Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437947;
	b=lz6GrSzGaX+mmJ87NR80dAB3QNtD8A72e5b61w4oydw35JfXhuJRbTTqJfVdUEtrl4xW
	 RTsl9wQS/4R/Duc+jZGJ3Gapp0Vf1ZMK5vW6h8KKVNlZayoKjC4rPX2UJ51lzcVP/7kA9
	 zUQSsimkulDc/NzTNb8rcQ+j88Zd8p1eKeAKQz/0ngFFZ5+0pc03O6ooN9mT2cj5wnxAj
	 I3oe4S4lE6lCsi+2MHmdXJGw0vDT0LUPkh8UEU3UJ1KPKuCoSKUnpi9VFLEn+OBJPz8Le
	 O2o+RHdyS1ncdEaJ1UHOWRTP8/4zaYJotZZ5QThsUeuCBNTgQ3oIaGh5pEQEO1OIm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wWShK1o7oQbxP+M5P2un0qlrNcDf566cCOZY5oKYjM4=;
	b=vQ47v13GiVuZD1ExjCLRr014G8y4bkqkQM2HS0ddrLbz6yA8OUZpOmGNagpCM87mz57R
	 buecdTDV6OvJCKo4jCp3R8hAHRPiQRGCO2UwNxNAGGa+Z5GwwQubo5hkXyjEtPO09RxDS
	 L9MTL9bQJm1EwnP9Ns19n8EDnOEI7vovJBv5tutq6a4kYKrJYz05+eZjzoqfgQlQ00zTN
	 X45BvwkOdizrWSXVuWKL4vv+l45MtMMa2Xkt57ijRUZr6COWsZDC74Ipv6dPfzguNiW78
	 FMH9kSwkii2QynPh1cCizaangwcvG1ynCdok0JE/zDx/sYdxTwUNwSG/sN1L2SjOV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUT5bwyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964A0606A6AF;
	Wed, 16 Dec 2026 16:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUT5bwyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98701F01569;
	Wed, 16 Dec 2026 16:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437947;
	bh=wWShK1o7oQbxP+M5P2un0qlrNcDf566cCOZY5oKYjM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VUT5bwywAzFlL7uo4CY0qJUqSG83eFcq+t++GnwqEEkssflUheYAYVFNOV6YsC3vY
	 K8ZnHagynaPPK54tBY6giYj9w4b9LeFjU+e0Ms9D6BoFnArEpgTi6+v//e1Qlyl1Hq
	 yx1e/D6xw/KVZIzK2ML1vWjjCwb+0KHYvSSfoHYc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qing Wang <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 167/986] perf/core: Preserve parent lost counts in inherited group reads
Date: Wed, 16 Dec 2026 15:40:26 +0100
Message-ID: <20261216145333.540377150@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Qing Wang <wangqing7171@gmail.com>

[ Upstream commit ec8f9151f5ccc4403ee0e8687104b9bff193d389 ]

perf_read_group() first reads the parent group's lost counts, then
reads the inherited child group's lost counts to the same slots in
the read buffer, overwriting the parent group's values.

__perf_output_begin() only increments the parent lost_samples count,
and all the child lost_samples count should be 0. So fix it by the
easier code '+='.

Selftest result, by ARM64 qemu(task-clock event):

Version     before-fork forked  child-exit
Base        495         0       495
`+=`        496         496     496

Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of lost samples")
Suggestions-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261210055944.3521579-1-wangqing7171@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ff9752ff8ff82..444f199b6f039 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6028,14 +6028,14 @@ static int __perf_read_group_add(struct perf_event *leader,
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
 	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+		values[n++] += atomic64_read(&leader->lost_samples);
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
 		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+			values[n++] += atomic64_read(&sub->lost_samples);
 	}
 
 unlock:
-- 
2.53.0



