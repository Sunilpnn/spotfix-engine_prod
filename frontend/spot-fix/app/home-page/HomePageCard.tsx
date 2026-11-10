"use client";

import React, { useState, useEffect, useRef, useCallback, useMemo } from "react";
import Link from "next/link";

import style from "./DashboardLayout.module.css";
import TicketViewCard from "@/app/ticket-view/[id]/TicketViewCard";

import { Oleo_Script } from "next/font/google";
import PostLikeCard from "@/app/post-like/PostLikeCard";
import PostCommentsCard from "@/app/post-comments/PostCommentsCard";

// Direct API imports
import { TicketResourceApi, AttachmentResourceApi } from '@/src/app/shared/api';

import {
  FiHome,
  FiSearch,
  FiShare2,
  FiLogIn,
  FiX,
  FiChevronLeft,
  FiChevronRight
} from "react-icons/fi";

const oleoScript = Oleo_Script({
  weight: "400",
  subsets: ["latin"],
});

// FeedCard receives a single post as a prop and fetches only its attachments
function FeedCard({ post }: { post: any }) {
  const [attachments, setAttachments] = useState<any[]>([]);
  const [currentIndex, setCurrentIndex] = useState<number | null>(null); // Track active image index for modal
  const ticketId = post?.id || post?.ticketId || post?.ticket?.id;

  const descriptionText =
    post?.desc ||
    post?.description ||
    post?.details ||
    post?.ticketDescription ||
    post?.complaintDetails ||
    post?.comment ||
    "No description provided";

  const attachmentApi = useMemo(() => new AttachmentResourceApi(), []);

  useEffect(() => {
    let isMounted = true;

    const fetchAttachments = async () => {
      if (!ticketId) {
        if (isMounted) setAttachments([]);
        return;
      }

      try {
        const response = await attachmentApi.getAllAttachments({
          ticketIdEquals: Number(ticketId),
        });

        const rawData = (response as any)?.data || response;
        const attachmentList = Array.isArray(rawData) ? rawData : [];

        if (isMounted) {
          setAttachments(attachmentList);
        }
      } catch (error) {

        if (isMounted) {
          setAttachments([]);
          console.error("Error fetching attachments for ticket:", ticketId, error);
        }

      }
    };

    fetchAttachments();

    return () => {
      isMounted = false;
    };
  }, [ticketId, attachmentApi]);

  // Helper to extract image source from an attachment object
  const getImageSrc = (att: any) => {
    const base64Data = att.file || att.fileData || att.content;
    const contentType = att.fileContentType || att.fileDataContentType || att.fileType || "image/jpeg";

    return base64Data
      ? `data:${contentType};base64,${base64Data}`
      : att.filePath || att.url;
  };

  const handleNext = (e: React.MouseEvent) => {
    e.stopPropagation();
    if (currentIndex !== null) {
      setCurrentIndex((prev) => (prev! + 1) % attachments.length);
    }
  };

  const handlePrev = (e: React.MouseEvent) => {
    e.stopPropagation();
    if (currentIndex !== null) {
      setCurrentIndex((prev) => (prev! - 1 + attachments.length) % attachments.length);
    }
  };

  return (
    <article className={style.postCard}>
      <div className={style.cardContent}>
        <div className={style.postText}>
          <h3>{post.reportedBy?.login || post.reportedBy || "Anonymous"}</h3>
          <h4>{"Ticket Id : " + post.id}</h4>
          <h3>{post.title || post.complaintType}</h3>
          <p className={style.cardDesc}>{descriptionText}</p>
        </div>

        {attachments && attachments.length > 0 && (
          <div className={style.photoContainer}>
            {attachments.map((att, index) => {
              const imageSrc = getImageSrc(att);

              return (
                <img
                  key={att.id || index}
                  src={imageSrc}
                  alt={att.fileName || `Attachment ${index + 1}`}
                  className={style.postImage}
                  onClick={() => setCurrentIndex(index)} // Open modal at this specific index
                  style={{ cursor: "pointer" }}
                />
              );
            })}
          </div>
        )}
      </div>

      <div className={style.postActions}>
        <PostLikeCard myTicket={ticketId} />
        <PostCommentsCard myTicket={ticketId} />
        <button aria-label="Share"><FiShare2 /></button>
        <Link href={`/ticket-view/${ticketId}`}>View</Link>
      </div>

      {/* Full-screen Carousel Modal Viewer */}
      {currentIndex !== null && (
        <div
          style={{
            position: "fixed",
            top: 0,
            left: 0,
            width: "100vw",
            height: "100vh",
            backgroundColor: "rgba(0, 0, 0, 0.9)",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            zIndex: 9999,
          }}
          onClick={() => setCurrentIndex(null)}
        >
          {/* Close Button */}
          <button
            onClick={() => setCurrentIndex(null)}
            style={{
              position: "absolute",
              top: "20px",
              right: "20px",
              background: "white",
              border: "none",
              borderRadius: "50%",
              width: "40px",
              height: "40px",
              display: "flex",
              alignItems: "center",
              justifyContent: "center",
              cursor: "pointer",
              fontSize: "20px",
              zIndex: 10000
            }}
          >
            <FiX />
          </button>

          {/* Left Arrow (Only show if more than 1 attachment) */}
          {attachments.length > 1 && (
            <button
              onClick={handlePrev}
              style={{
                position: "absolute",
                left: "20px",
                background: "rgba(255, 255, 255, 0.8)",
                border: "none",
                borderRadius: "50%",
                width: "45px",
                height: "45px",
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                cursor: "pointer",
                fontSize: "24px",
                zIndex: 10000
              }}
            >
              <FiChevronLeft />
            </button>
          )}

          {/* Active Image   viewing */}


          <img
            src={getImageSrc(attachments[currentIndex])}
            alt="Full size attachment preview"
            style={{
              maxWidth: "80%",
              maxHeight: "85%",
              objectFit: "contain",
              borderRadius: "8px"
            }}
            onClick={(e) => e.stopPropagation()}
          />



          {/* Right Arrow (Only show if more than 1 attachment) */}
          {attachments.length > 1 && (
            <button
              onClick={handleNext}
              style={{
                position: "absolute",
                right: "20px",
                background: "rgba(255, 255, 255, 0.8)",
                border: "none",
                borderRadius: "50%",
                width: "45px",
                height: "45px",
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                cursor: "pointer",
                fontSize: "24px",
                zIndex: 10000
              }}
            >
              <FiChevronRight />
            </button>
          )}

          {/* Image counter indicator (e.g. 1 / 3) */}
          {attachments.length > 1 && (
            <div
              style={{
                position: "absolute",
                bottom: "20px",
                color: "white",
                background: "rgba(0, 0, 0, 0.6)",
                padding: "6px 12px",
                borderRadius: "20px",
                fontSize: "14px"
              }}
            >
              {currentIndex + 1} / {attachments.length}
            </div>
          )}
        </div>
      )}
    </article>
  );
}

export default function DashboardLayout() {
  const [showSettings, setShowSettings] = useState(false);
  const PAGE_SIZE = 3;

  const [posts, setPosts] = useState<any[]>([]);
  const [allFetchedData, setAllFetchedData] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [hasMore, setHasMore] = useState(true);

  const pageRef = useRef(1);
  const loadingRef = useRef(false);
  const hasMoreRef = useRef(true);
  const loaderRef = useRef<HTMLDivElement | null>(null);

  // Initialize Ticket API
  const ticketApi = useMemo(() => new TicketResourceApi(), []);

  // Direct fetch with descending sort
  useEffect(() => {
    let isMounted = true;

    const fetchTickets = async () => {
      setLoading(true);
      try {
        const response = await ticketApi.getAllTickets({
          page: 0,
          size: 1000,
        });
        const rawData = (response as any)?.data || response;
        const ticketList = Array.isArray(rawData) ? rawData : [];

        // Sort descending by ID (newest first)
        ticketList.sort((a, b) => Number(b.id) - Number(a.id));

        if (isMounted) {
          setAllFetchedData(ticketList);
          setPosts(ticketList.slice(0, PAGE_SIZE));

          const moreAvailable = ticketList.length > PAGE_SIZE;
          setHasMore(moreAvailable);
          hasMoreRef.current = moreAvailable;
        }
      } catch (error) {
        console.error("Error fetching tickets directly:", error);
      } finally {
        if (isMounted) setLoading(false);
      }
    };

    fetchTickets();

    return () => {
      isMounted = false;
    };
  }, [ticketApi, PAGE_SIZE]);

  // Handle infinite scroll pagination from the fetched list
  const fetchMorePosts = useCallback(() => {
    if (loadingRef.current || !hasMoreRef.current || allFetchedData.length === 0) return;

    loadingRef.current = true;
    setLoading(true);

    setTimeout(() => {
      const currentPage = pageRef.current;
      const start = currentPage * PAGE_SIZE;
      const end = start + PAGE_SIZE;
      const nextPosts = allFetchedData.slice(start, end);

      if (nextPosts.length === 0) {
        setHasMore(false);
        hasMoreRef.current = false;
        setLoading(false);
        loadingRef.current = false;
        return;
      }

      setPosts((prev) => [...prev, ...nextPosts]);
      pageRef.current = currentPage + 1;

      if (start + PAGE_SIZE >= allFetchedData.length) {
        setHasMore(false);
        hasMoreRef.current = false;
      }

      setLoading(false);
      loadingRef.current = false;
    }, 500);
  }, [allFetchedData, PAGE_SIZE]);

  // Intersection observer for scrolling
  useEffect(() => {
    const target = loaderRef.current;
    if (!target) return;

    const observer = new IntersectionObserver(
      (entries) => {
        if (entries[0].isIntersecting && hasMoreRef.current && !loadingRef.current) {
          fetchMorePosts();
        }
      },
      {
        root: null,
        rootMargin: "200px",
        threshold: 0.1,
      }
    );

    observer.observe(target);
    return () => {
      if (target) observer.unobserve(target);
    };
  }, [fetchMorePosts]);

  return (
    <div className={style.mobileWrapper}>
      <div className={style.mobileScreen}>
        {/* Top App Bar */}
        <header className={style.appHeader}>
          <h1 className={`${oleoScript.className} ${style.brandTitle}`}>
            ♻️ Spot Fix
          </h1>
          <div className={style.headerIcons}>
            <button className={style.iconBtn} aria-label="Favorites">
              ❤️
            </button>

            <div className={style.settingsWrapper}>
              <button
                type="button"
                className={style.settingsButton}
                onClick={() => setShowSettings((prev) => !prev)}
              >
                ⚙️ Settings
              </button>

              {showSettings && (
                <div className={style.settingsMenu}>
                  <Link href="/admin-dashboard">🛠️ Admin Dashboard</Link>
                  <Link href="/user-profile">👤 User Profile</Link>
                  <Link href="/settings-page">⚙️ Account Settings</Link>
                </div>
              )}
            </div>
          </div>
        </header>

        {/* Complaints Feed List */}
        <main className={style.feedContainer}>
          <div className={style.feedList}>
            {posts.map((post) => (
              <FeedCard key={post.id} post={post} />
            ))}
          </div>

          <div ref={loaderRef} className={style.loadingIndicator}>
            {loading && <p>Loading more...</p>}
            {!hasMore && posts.length > 0 && <p>No more complaints</p>}
          </div>
        </main>

        {/* Floating Action Button */}
        <Link href="/raise-issue" className={style.fabButton}>
          +
        </Link>

        {/* Bottom Navigation */}
        <nav className={style.bottomNav}>
          <Link href="/dashboard" className={`${style.navItem} ${style.active}`}>
            <span><FiHome /></span> HOME
          </Link>
          <Link href="/search" className={style.navItem}>
            <span><FiSearch /></span> SEARCH
          </Link>
          <Link href="/login-form" className={style.navItem}>
            <span><FiLogIn /></span> User Profile
          </Link>
        </nav>
      </div>
    </div>
  );
}