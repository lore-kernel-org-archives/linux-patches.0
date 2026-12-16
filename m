Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438407;
	b=QRtBesku/1SFzTsooo9oswGXiU//hUmArMV84PlTH4GESzigc2iS8yzV3JOLxfEhxYPf
	 0AcSUcWxHAtl59cRQcO5Vd40qxJOPNRGtCgp2ym4JYNEPn/r37BQz8U0t+ytx2nWVykQs
	 oBPmp0VrBcRf4jySJYJgAJ4BNVZ7xXr8n84fXv6JykxlkB3iJnEKmnF5bnjEOROHCOPh4
	 Qh2ahGVQWrqH8ugDHBgM0+WqDfRP5W+3UNJ9VlRNX1kx65EYAWGbc7g3xsls81MWlePEi
	 0qwaZA0HCIzL/NGRJaST+Oh4RK18iaBH36sFkx17r47tpSdVaE8b54fvNfiwIfEanBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/656tDbtBdekledPlEQACYvk5y/wMDay+lACB1dMg0=;
	b=MYZ81o6A/tNZSSWsGVaAc4H8FxEpbqwQ3SDeSQt2qm53vVIgyHLGg0PBmGFVYQMJa1MH
	 tXtXgBuDivq984La1WUKxM3sNKKcsxpQWHkacIhJgkzFYLcs0a3mCTiCyyPYZrnN8/HCq
	 Ewjfgp+JyDJzjfjEetEyisOnyHqELh1PSlq4i+OFhPl/drNwWtJByT53YKCEEHrhAd7wF
	 BtiSwtFXmXLg2IZ+5wqpZpXE6H+Il0j3zow5eeaft6Ya0V80itkV7QOvNaNdk3d9NzOHM
	 WAcq69mkpYetJkCYXQhNKjptr8yh2HOEb8Y65Do183m/jQBpDjVVfqQ5vpXB18ORdwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kQiWV5JZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35C6606A320;
	Wed, 16 Dec 2026 16:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kQiWV5JZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319441F00936;
	Wed, 16 Dec 2026 16:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438407;
	bh=r/656tDbtBdekledPlEQACYvk5y/wMDay+lACB1dMg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kQiWV5JZK+ZXL9RA9qqcA4Syku0muhsyGOBKpDW43cbsVD6lLX5eu8N3pkRib5BVh
	 /jsFMXeERJmxrd9I0VPsuPkx5l+6uoBLWt/REvn3eF0R3HkwIRT1Zi2aUd4NS9GJRa
	 5qEaJszL3dQ3HzxVoo99jET88XXIjp4CMqTDqSSU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaewon Jung <jaewon8868@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 332/986] tracing: Keep copying markers when one instance is stopped
Date: Wed, 16 Dec 2026 15:43:11 +0100
Message-ID: <20261216145337.266857530@linuxfoundation.org>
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

From: Jaewon Jung <jaewon8868@gmail.com>

[ Upstream commit 09ee6ce0a9496b39cb8682101912e8f9291df61d ]

When several instances enable copy_trace_marker, stopping one instance
can prevent the remaining buffers from receiving markers.

Continue copying text and raw markers even if one copy fails. Return the
largest successful write length, or -ENODEV if no write succeeds.

Link: https://patch.msgid.link/20261104232046.32519-1-jaewon8868@gmail.com
Fixes: 7b382efd5e8a ("tracing: Allow the top level trace_marker to write into another instances")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index a0db559b37220..e8dc86ec0dbe7 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -7459,9 +7459,10 @@ tracing_mark_write(struct file *filp, const char __user *ubuf,
 	if (tr == &global_trace) {
 		guard(rcu)();
 		list_for_each_entry_rcu(tr, &marker_copies, marker_list) {
-			written = write_marker_to_buffer(tr, buf, cnt, ip);
-			if (written < 0)
-				break;
+			ssize_t w = write_marker_to_buffer(tr, buf, cnt, ip);
+
+			if (w >= 0 && w > written)
+				written = w;
 		}
 	} else {
 		written = write_marker_to_buffer(tr, buf, cnt, ip);
@@ -7539,9 +7540,10 @@ tracing_mark_raw_write(struct file *filp, const char __user *ubuf,
 	if (tr == &global_trace) {
 		guard(rcu)();
 		list_for_each_entry_rcu(tr, &marker_copies, marker_list) {
-			written = write_raw_marker_to_buffer(tr, buf, cnt);
-			if (written < 0)
-				break;
+			ssize_t w = write_raw_marker_to_buffer(tr, buf, cnt);
+
+			if (w >= 0 && w > written)
+				written = w;
 		}
 	} else {
 		written = write_raw_marker_to_buffer(tr, buf, cnt);
-- 
2.53.0



