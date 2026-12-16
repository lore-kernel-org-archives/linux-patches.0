Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440077;
	b=z9CJI9c1ha1lTgLGtO5OLf45Efz56wfdmuArpQ7rjZt/ARFOYgMJEwIhNsVdogslPhE4
	 /sZ39Yl0MvtmsmbBYueKlRFvG4cwEvzPFYjcrJrXhMUqxOCdh7zW9UXjsc7UY5cDYKS6D
	 cSc13AFMWEvgWbNvHjCmpfZUQMh+b3sXR9LdZmPzt6uXnSmuGWnl3p9EX7fs94nvqeStX
	 kL9ea2cxxBOep/hfRSAU49kBCs2M7DchHhmACGgHgeHYfL0LUw3DT1qC/tiUBga11E02W
	 HXqcvIKEkDU8sFqEDjW3wJv0/RQ4Y5gnqK03mK4hvnqIOzbn+LsSYdhUHDgO0CiqEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9GFbaygXDUAfpgPSJvyJ6GQaz+KlyuSmO8Rd+4g3RgU=;
	b=Mg6jkazke/cLWLGodNv+n36s13bvxkaXoBfQle2sxwKBv4b61MmJHEdpHSx26qTovxTD
	 X8adR07Ioe60/P1XgCmQc1N0LkfwINzotkbs8TAbdenv8KHCHyYtode6bOEinfqRC6PM5
	 Sg4AA34J2YDrSXUSo+CiERM9vmgZi0x/l7ShzauYYkUHvSOfcEz+KwtMDDI6h/2ozp/7Q
	 tSTYQWbYm8XgYwzQqfCQTr6VqzyJKES2JXlt2an944C5JK6j8wwJtEUbvklopumBcf1aK
	 1m068KVNI7IGSNwJ73AelUs8mrp9h8gYNOTI1NXkvdO4+BJg91zcOQ0t2Ag9vQNXNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R7KhOhHq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AE0606A322;
	Wed, 16 Dec 2026 16:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R7KhOhHq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904B81F01566;
	Wed, 16 Dec 2026 16:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440077;
	bh=9GFbaygXDUAfpgPSJvyJ6GQaz+KlyuSmO8Rd+4g3RgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R7KhOhHq0Z/0FUhlVvrq0qQB/WXLE5ZNI8bDctKo1fprKk+iDtDcsO0etJKH2txnp
	 EB4bhgxVQUT9rdQpUi0l9ijm70bJZgGb6Qg/2zU5y0Nh3X83wPKPHwHiw0n0IgQjio
	 //YYhCUiePBfBq68Z54c26a/XRZAUAuvW811VuWE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dominik Maier <dmnk@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 887/986] udp: only quit inuse scan early on identical SO_REUSEPORT sockets
Date: Wed, 16 Dec 2026 15:52:26 +0100
Message-ID: <20261216145350.218418766@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dominik Maier <dmnk@google.com>

[ Upstream commit d77700039d09479f81f0bc8b73002af8ec95d3f7 ]

Commit df560056d960 ("udp: inuse checks can quit early for reuseport")
optimized udp_lib_lport_inuse() and udp_lib_lport_inuse2() to return 0
immediately upon encountering the first same-UID SO_REUSEPORT socket
that matches under wildcard conflict rules.

However, a socket that matches under wildcard rules (or shares only a
relaxed subset of bind attributes) does not guarantee that the remaining
sockets in hslot->head or hslot2->head are conflict-free for the new
socket. Because IPv4 UDP sockets prepend to the head of the hash chain,
an unprivileged local user can bind a non-conflicting SO_REUSEPORT
socket (e.g., 127.0.0.2:PORT) ahead of another user's exclusive
127.0.0.1:PORT UDP listener, then bind 0.0.0.0:PORT (returning early on
127.0.0.2:PORT without reaching the exclusive listener), and finally
bind 127.0.0.1:PORT at the head of hslot2->head to intercept cross-UID
UDP datagrams.

Only take the O(1) early exit when sk and sk2 share the exact same
conflict domain (sk_family, ipv6_only_sock(), sk_bound_dev_if,
sk_reuse, and exact receive address via inet_rcv_saddr_equal() with
match_wildcard=false), and continue scanning the hash chain otherwise.
This preserves O(1) bind scaling for identical SO_REUSEPORT groups while
preventing cross-UID conflict checks from being skipped.

This issue was discovered with an AI-assisted code review tool (ARTIST)
and reproduced in QEMU/KVM on an unmodified v7.4-rc3 kernel without
kernel modifications or error injection; a standalone reproducer is
available on request. This revised exact-match fastpath patch was
compile-tested with -Werror and checked with checkpatch.pl --strict; it
has not yet been runtime-tested against the reproducer or kernel
selftests.

Fixes: df560056d960 ("udp: inuse checks can quit early for reuseport")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
Link: https://patch.msgid.link/20261119192142.2637952-1-dmnk@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Inlined the upstream helper’s exact-match checks in both port scans. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/udp.c |   20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -157,7 +157,12 @@ static int udp_lib_lport_inuse(struct ne
 			if (sk2->sk_reuseport && sk->sk_reuseport &&
 			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 			    uid_eq(uid, sk_uid(sk2))) {
-				if (!bitmap)
+				if (!bitmap &&
+				    sk2->sk_family == sk->sk_family &&
+				    ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&
+				    sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
+				    sk2->sk_reuse == sk->sk_reuse &&
+				    inet_rcv_saddr_equal(sk, sk2, false))
 					return 0;
 			} else {
 				if (!bitmap)
@@ -194,10 +199,17 @@ static int udp_lib_lport_inuse2(struct n
 			if (sk2->sk_reuseport && sk->sk_reuseport &&
 			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 			    uid_eq(uid, sk_uid(sk2))) {
-				res = 0;
-			} else {
-				res = 1;
+				if (sk2->sk_family == sk->sk_family &&
+				    ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&
+				    sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
+				    sk2->sk_reuse == sk->sk_reuse &&
+				    inet_rcv_saddr_equal(sk, sk2, false)) {
+					res = 0;
+					break;
+				}
+				continue;
 			}
+			res = 1;
 			break;
 		}
 	}


